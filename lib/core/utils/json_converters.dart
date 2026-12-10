import 'package:freezed_annotation/freezed_annotation.dart';

class NullableStringConverter implements JsonConverter<String, String?> {
  const NullableStringConverter();

  @override
  String fromJson(String? json) => json ?? '';

  @override
  String? toJson(String object) => object.isEmpty ? null : object;
}
