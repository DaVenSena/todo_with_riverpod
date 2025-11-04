import 'package:flutter_test/flutter_test.dart';
import 'package:todo_riverpod/data/entities/tasks.dart';

void main() {
  group('TaskEntity', () {
    test('debe crear una TaskEntity correctamente', () {
      final entity = TaskEntity(
        id: 1,
        userId: 1,
        title: 'Test Task',
        description: 'Test Description',
        isDone: 0,
      );

      expect(entity.id, 1);
      expect(entity.userId, 1);
      expect(entity.title, 'Test Task');
      expect(entity.description, 'Test Description');
      expect(entity.isDone, 0);
    });

    test('debe convertir TaskEntity a JSON correctamente', () {
      final now = DateTime.now();
      final entity = TaskEntity(
        id: 1,
        userId: 1,
        title: 'Test Task',
        description: 'Test Description',
        isDone: 1,
        createdAt: now,
        updatedAt: now,
      );

      final json = entity.toJson();

      expect(json['id'], 1);
      expect(json['userId'], 1);
      expect(json['title'], 'Test Task');
      expect(json['description'], 'Test Description');
      expect(json['isDone'], 1);
      expect(json['createdAt'], isNotNull);
      expect(json['updatedAt'], isNotNull);
    });

    test('debe crear TaskEntity desde JSON correctamente', () {
      final now = DateTime.now();
      final json = {
        'id': 1,
        'userId': 1,
        'title': 'Test Task',
        'description': 'Test Description',
        'isDone': 1,
        'createdAt': now.toIso8601String(),
        'updatedAt': now.toIso8601String(),
      };

      final entity = TaskEntity.fromJson(json);

      expect(entity.id, 1);
      expect(entity.userId, 1);
      expect(entity.title, 'Test Task');
      expect(entity.description, 'Test Description');
      expect(entity.isDone, 1);
      expect(entity.createdAt, isNotNull);
      expect(entity.updatedAt, isNotNull);
    });

    test('debe tener isDone=0 por defecto', () {
      final entity = TaskEntity(userId: 1, title: 'Test', description: 'Test');

      expect(entity.isDone, 0);
    });

    test('copyWith debe crear una copia con valores actualizados', () {
      final original = TaskEntity(
        id: 1,
        userId: 1,
        title: 'Original',
        description: 'Original Description',
        isDone: 0,
      );

      final copied = original.copyWith(title: 'Updated', isDone: 1);

      expect(copied.id, 1);
      expect(copied.userId, 1);
      expect(copied.title, 'Updated');
      expect(copied.description, 'Original Description');
      expect(copied.isDone, 1);
    });

    test('copyWith sin parámetros debe retornar copia idéntica', () {
      final original = TaskEntity(
        id: 1,
        userId: 1,
        title: 'Original',
        description: 'Original Description',
        isDone: 0,
      );

      final copied = original.copyWith();

      expect(copied.id, original.id);
      expect(copied.userId, original.userId);
      expect(copied.title, original.title);
      expect(copied.description, original.description);
      expect(copied.isDone, original.isDone);
    });
  });
}
