import 'package:freezed_annotation/freezed_annotation.dart';
import 'user.dart';

part 'tool.freezed.dart';
part 'tool.g.dart';

enum ToolStatus { available, inUse, maintenance }

@freezed
sealed class Tool with _$Tool {
  const Tool._();

  const factory Tool({
    required String id,
    required String gardenId,
    required String name,
    required ToolStatus status,
    required String location,
    @JsonKey(name: 'used_by_id') String? usedById,
    DateTime? lastUsed,
    required int quantity,
    @JsonKey(includeToJson: false) User? users,
  }) = _Tool;

  factory Tool.fromJson(Map<String, dynamic> json) => _$ToolFromJson(json);

  String get usedByName => users?.name ?? 'Não atribuído';
}
