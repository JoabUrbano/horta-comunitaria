import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'active_garden_provider.g.dart';

@Riverpod(keepAlive: true)
class ActiveGarden extends _$ActiveGarden {
  @override
  String? build() {
    return null; // No garden selected initially
  }

  void setGardenId(String? id) {
    state = id;
  }
}
