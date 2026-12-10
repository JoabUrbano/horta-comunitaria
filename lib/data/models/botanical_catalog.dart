import 'package:freezed_annotation/freezed_annotation.dart';

part 'botanical_catalog.freezed.dart';
part 'botanical_catalog.g.dart';

@freezed
sealed class BotanicalCatalog with _$BotanicalCatalog {
  const factory BotanicalCatalog({
    required String id,
    required String name,
    required String season,
  }) = _BotanicalCatalog;

  factory BotanicalCatalog.fromJson(Map<String, dynamic> json) =>
      _$BotanicalCatalogFromJson(json);
}
