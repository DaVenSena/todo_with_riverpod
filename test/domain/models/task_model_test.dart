import 'package:flutter_test/flutter_test.dart';
import 'package:todo_riverpod/data/entities/tasks.dart';
import 'package:todo_riverpod/domain/models/tasks.dart';

void main() {
  group('TaskModel', () {
    test('debe crear un TaskModel correctamente', () {
      final task = TaskModel(
        id: 1,
        userId: 1,
        title: 'Test Task',
        description: 'Test Description',
        isDone: false,
      );

      expect(task.id, 1);
      expect(task.userId, 1);
      expect(task.title, 'Test Task');
      expect(task.description, 'Test Description');
      expect(task.isDone, false);
    });

    test('debe crear un TaskModel desde TaskEntity', () {
      final entity = TaskEntity(
        id: 1,
        userId: 1,
        title: 'Test Task',
        description: 'Test Description',
        isDone: 1,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 2),
      );

      final model = TaskModel.fromEntity(entity);

      expect(model.id, 1);
      expect(model.userId, 1);
      expect(model.title, 'Test Task');
      expect(model.description, 'Test Description');
      expect(model.isDone, true);
      expect(model.createdAt, DateTime(2024, 1, 1));
      expect(model.updatedAt, DateTime(2024, 1, 2));
    });

    test('debe convertir isDone=1 de entity a true en model', () {
      final entity = TaskEntity(
        userId: 1,
        title: 'Test',
        description: 'Test',
        isDone: 1,
      );

      final model = TaskModel.fromEntity(entity);
      expect(model.isDone, true);
    });

    test('debe convertir isDone=0 de entity a false en model', () {
      final entity = TaskEntity(
        userId: 1,
        title: 'Test',
        description: 'Test',
        isDone: 0,
      );

      final model = TaskModel.fromEntity(entity);
      expect(model.isDone, false);
    });

    test('debe convertir TaskModel a TaskEntity', () {
      final model = TaskModel(
        id: 1,
        userId: 1,
        title: 'Test Task',
        description: 'Test Description',
        isDone: true,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 2),
      );

      final entity = model.toEntity();

      expect(entity.id, 1);
      expect(entity.userId, 1);
      expect(entity.title, 'Test Task');
      expect(entity.description, 'Test Description');
      expect(entity.isDone, 1);
      expect(entity.createdAt, DateTime(2024, 1, 1));
      expect(entity.updatedAt, DateTime(2024, 1, 2));
    });

    test('debe convertir isDone=true de model a 1 en entity', () {
      final model = TaskModel(
        userId: 1,
        title: 'Test',
        description: 'Test',
        isDone: true,
      );

      final entity = model.toEntity();
      expect(entity.isDone, 1);
    });

    test('debe convertir isDone=false de model a 0 en entity', () {
      final model = TaskModel(
        userId: 1,
        title: 'Test',
        description: 'Test',
        isDone: false,
      );

      final entity = model.toEntity();
      expect(entity.isDone, 0);
    });

    test('debe tener isDone=false por defecto', () {
      final model = TaskModel(userId: 1, title: 'Test', description: 'Test');

      expect(model.isDone, false);
    });
  });
}
