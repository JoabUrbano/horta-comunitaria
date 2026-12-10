import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/models/occurrence.dart';
import '../../data/providers/occurrences_provider.dart';
import '../../data/providers/active_garden_provider.dart';
import '../../data/providers/plots_provider.dart';
import '../../data/providers/supabase_provider.dart';
import 'form_modal.dart';

final occurrenceFormControllerProvider =
    AsyncNotifierProvider<OccurrenceFormController, void>(
      OccurrenceFormController.new,
    );

class OccurrenceFormController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> save(SharedOccurrence occ, {required bool isNew}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      if (isNew) {
        await ref.read(occurrencesProvider.notifier).add(occ);
      } else {
        await ref.read(occurrencesProvider.notifier).updateOccurrence(occ);
      }
    });
  }
}

class OccurrenceFormModal extends ConsumerStatefulWidget {
  final SharedOccurrence? occurrence;
  final String? initialPlotId;

  const OccurrenceFormModal({super.key, this.occurrence, this.initialPlotId});

  static Future<void> show(
    BuildContext context, {
    SharedOccurrence? occurrence,
    String? initialPlotId,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return OccurrenceFormModal(
          occurrence: occurrence,
          initialPlotId: initialPlotId,
        );
      },
    );
  }

  @override
  ConsumerState<OccurrenceFormModal> createState() =>
      _OccurrenceFormModalState();
}

class _OccurrenceFormModalState extends ConsumerState<OccurrenceFormModal> {
  final _formKey = GlobalKey<FormState>();

  late OccurrenceType _type;
  late Severity _severity;
  String? _plotId;

  late TextEditingController _descriptionController;
  late TextEditingController _actionController;

  @override
  void initState() {
    super.initState();
    _type = widget.occurrence?.type ?? OccurrenceType.praga;
    _severity = widget.occurrence?.severity ?? Severity.medium;
    _plotId = widget.occurrence?.plotId ?? widget.initialPlotId;

    _descriptionController = TextEditingController(
      text: widget.occurrence?.description ?? '',
    );
    _actionController = TextEditingController(
      text: widget.occurrence?.action ?? '',
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _actionController.dispose();
    super.dispose();
  }

  String _getOccLabel(OccurrenceType t) {
    switch (t) {
      case OccurrenceType.praga:
        return 'Praga';
      case OccurrenceType.doenca:
        return 'Doença';
      case OccurrenceType.dano:
        return 'Dano físico';
      case OccurrenceType.clima:
        return 'Clima adverso';
      case OccurrenceType.manutencao:
        return 'Necessita manutenção';
      case OccurrenceType.faltaAgua:
        return 'Falta de água';
      case OccurrenceType.outro:
        return 'Outro';
    }
  }

  @override
  Widget build(BuildContext context) {
    final plots = ref.watch(plotsProvider).value ?? [];

    // Safely validate plotId against available plots
    if (_plotId != null && !plots.any((p) => p.id == _plotId)) {
      _plotId = null;
    }

    ref.listen(occurrenceFormControllerProvider, (prev, next) {
      next.whenOrNull(
        error: (err, st) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erro ao salvar ocorrência: $err'),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        },
        data: (_) {
          if (prev?.isLoading == true) {
            Navigator.of(context).pop();
          }
        },
      );
    });

    final formState = ref.watch(occurrenceFormControllerProvider);

    return FormModal(
      title: widget.occurrence == null
          ? 'Registrar Ocorrência'
          : 'Editar Ocorrência',
      isSaving: formState.isLoading,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<OccurrenceType>(
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Tipo',
                border: OutlineInputBorder(),
              ),
              initialValue: _type,
              items: OccurrenceType.values.map((t) {
                return DropdownMenuItem(
                  value: t,
                  child: Text(_getOccLabel(t), overflow: TextOverflow.ellipsis),
                );
              }).toList(),
              onChanged: (v) {
                if (v != null) setState(() => _type = v);
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<Severity>(
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Gravidade',
                border: OutlineInputBorder(),
              ),
              initialValue: _severity,
              items: const [
                DropdownMenuItem(value: Severity.low, child: Text('Baixa')),
                DropdownMenuItem(value: Severity.medium, child: Text('Média')),
                DropdownMenuItem(value: Severity.high, child: Text('Alta')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _severity = v);
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String?>(
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Canteiro',
                border: OutlineInputBorder(),
              ),
              initialValue: _plotId,
              items: [
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text('Geral / Nenhum'),
                ),
                ...plots.map(
                  (p) => DropdownMenuItem<String?>(
                    value: p.id,
                    child: Text('Canteiro ${p.number}'),
                  ),
                ),
              ],
              onChanged: (v) {
                setState(() => _plotId = v);
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Descrição',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Campo obrigatório' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _actionController,
              decoration: const InputDecoration(
                labelText: 'Ação Tomada',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
      onSave: () {
        if (!_formKey.currentState!.validate()) return;

        final description = _descriptionController.text.trim();
        final action = _actionController.text.trim();

        final gardenId = ref.read(activeGardenProvider);
        if (gardenId == null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Nenhum jardim ativo')));
          return;
        }

        final userId = ref.read(supabaseClientProvider).auth.currentUser!.id;

        final newOcc = SharedOccurrence(
          id: widget.occurrence?.id ?? const Uuid().v4(),
          gardenId: gardenId,
          type: _type,
          plotId: _plotId,
          severity: _severity,
          description: description,
          action: action,
          authorId: widget.occurrence?.authorId ?? userId,
          date: widget.occurrence?.date ?? DateTime.now(),
          resolved: widget.occurrence?.resolved ?? false,
        );

        ref
            .read(occurrenceFormControllerProvider.notifier)
            .save(newOcc, isNew: widget.occurrence == null);
      },
    );
  }
}
