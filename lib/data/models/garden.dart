import 'package:freezed_annotation/freezed_annotation.dart';

part 'garden.freezed.dart';
part 'garden.g.dart';

@freezed
sealed class Garden with _$Garden {
  const factory Garden({
    required String id,
    required String name,
    String? location,
    String? description,
    @Default(false) bool isPublic,
    DateTime? createdAt,
  }) = _Garden;

  factory Garden.fromJson(Map<String, dynamic> json) => _$GardenFromJson(json);
}
