import 'package:freezed_annotation/freezed_annotation.dart';


part 'event.freezed.dart';
part 'event.g.dart';

enum EventType { plantio, colheita, manutencao, educacao, reuniao, visita }

enum EventStatus { scheduled, completed, cancelled }

@freezed
sealed class SharedEvent with _$SharedEvent {
  const factory SharedEvent({
    required String id,
    required String gardenId,
    required String title,
    required DateTime startTime,
    required String location,
    required int capacity,
    @Default(0) int confirmed,
    @Default([]) List<String> confirmedVolunteers,
    required EventType type,
    String? description,
    @Default(EventStatus.scheduled) EventStatus status,
  }) = _SharedEvent;

  const SharedEvent._();

  factory SharedEvent.fromJson(Map<String, dynamic> json) =>
      _$SharedEventFromJson(json);

  Map<String, dynamic> toDatabaseJson() {
    final json = toJson();
    json.remove('confirmed');
    json.remove('confirmed_volunteers'); // because build.yaml converts to snake_case
    return json;
  }
}
