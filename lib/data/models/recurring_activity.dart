import 'package:freezed_annotation/freezed_annotation.dart';


part 'recurring_activity.freezed.dart';
part 'recurring_activity.g.dart';

enum Frequency { diaria, semanal, quinzenal, mensal }

enum Weekday { dom, seg, ter, qua, qui, sex, sab }

enum ActivityCategory {
  irrigacao,
  limpeza,
  adubacao,
  monitoramento,
  manutencao,
  colheita,
}

@freezed
sealed class RecurringActivity with _$RecurringActivity {
  const factory RecurringActivity({
    required String id,
    required String gardenId,
    required String title,
    required ActivityCategory category,
    required Frequency frequency,
    required List<Weekday> weekdays,
    required String time,
    required String duration,
    String? volunteerId,
    String? volunteerName,
    required String location,
    required bool active,
    DateTime? nextOccurrence,
    DateTime? lastDone,
    String? notes,
  }) = _RecurringActivity;

  factory RecurringActivity.fromJson(Map<String, dynamic> json) =>
      _$RecurringActivityFromJson(json);

  factory RecurringActivity.fromSupabaseJoin(Map<String, dynamic> json) {
    final cleanJson = Map<String, dynamic>.from(json);
    
    // Extract volunteer name from joined users table if present
    if (cleanJson['users'] != null) {
      final usersData = cleanJson['users'] as Map<String, dynamic>;
      cleanJson['volunteerName'] = usersData['name'];
      cleanJson.remove('users');
    }

    return RecurringActivity.fromJson(cleanJson);
  }
}
