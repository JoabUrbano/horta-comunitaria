import 'package:freezed_annotation/freezed_annotation.dart';
import 'plot.dart';
import 'user.dart';

part 'task.freezed.dart';
part 'task.g.dart';

enum TaskStatus { todo, inProgress, done, blockedProgress, missingMaterial }

enum TaskPriority { low, medium, high }

@freezed
sealed class SharedTask with _$SharedTask {
  const SharedTask._();

  const factory SharedTask({
    required String id,
    required String gardenId,
    required String title,
    String? volunteerId,
    String? plotId,
    DateTime? dueDate,
    required TaskStatus status,
    required TaskPriority priority,
    String? description,
    @JsonKey(includeToJson: false) Plot? plots,
    @JsonKey(includeToJson: false) User? users,
  }) = _SharedTask;

  factory SharedTask.fromJson(Map<String, dynamic> json) =>
      _$SharedTaskFromJson(json);

  String get volunteerName => users?.name ?? 'Não atribuído';
}
