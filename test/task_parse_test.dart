import 'package:flutter_test/flutter_test.dart';
import 'package:horta_app/data/models/task.dart';

void main() {
  test('Test Task Parsing', () {
    final json = {
      "id": "123e4567-e89b-12d3-a456-426614174000",
      "garden_id": "123e4567-e89b-12d3-a456-426614174001",
      "title": "Planting carrots",
      "status": "todo",
      "priority": "medium",
      "users": {
        "id": "123e4567-e89b-12d3-a456-426614174002",
        "name": "John Doe",
        "email": "john@example.com",
      },
    };
    final task = SharedTask.fromJson(json);
    expect(task.title, "Planting carrots");
  });
}
