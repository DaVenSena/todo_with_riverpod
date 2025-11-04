import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/data/data_source/base_datasource.dart';
import 'package:todo_riverpod/data/entities/tasks.dart';
import 'package:todo_riverpod/data/repository/tasks_repo_impl.dart';
import 'package:todo_riverpod/domain/models/tasks.dart';

import 'tasks_repo_impl_test.mocks.dart';

@GenerateMocks([BaseDataSource])
void main() {
  late TasksRepoImpl repository;
  late MockBaseDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockBaseDataSource();
    repository = TasksRepoImpl(dataSource: mockDataSource);
  });

  group('TasksRepoImpl', () {
    group('getTasks', () {
      test('debe obtener y convertir las tareas correctamente', () async {
        final entities = [
          TaskEntity(
            id: 1,
            userId: 1,
            title: 'Tarea 1',
            description: 'Descripción 1',
            isDone: 0,
          ),
          TaskEntity(
            id: 2,
            userId: 1,
            title: 'Tarea 2',
            description: 'Descripción 2',
            isDone: 1,
          ),
        ];

        when(mockDataSource.getTasks(1)).thenAnswer((_) async => entities);

        final result = await repository.getTasks(1);

        expect(result, isA<List<TaskModel>>());
        expect(result.length, 2);
        expect(result[0].id, 1);
        expect(result[0].isDone, false);
        expect(result[1].id, 2);
        expect(result[1].isDone, true);
        verify(mockDataSource.getTasks(1)).called(1);
      });

      test('debe retornar lista vacía cuando no hay tareas', () async {
        when(mockDataSource.getTasks(1)).thenAnswer((_) async => []);

        final result = await repository.getTasks(1);

        expect(result, isEmpty);
        verify(mockDataSource.getTasks(1)).called(1);
      });
    });

    group('addTask', () {
      test('debe agregar una tarea correctamente', () async {
        final model = TaskModel(
          userId: 1,
          title: 'Nueva Tarea',
          description: 'Descripción',
        );

        when(mockDataSource.addTask(any)).thenAnswer((_) async => true);

        final result = await repository.addTask(model);

        expect(result, true);
        verify(mockDataSource.addTask(any)).called(1);
      });
    });

    group('updateTask', () {
      test('debe actualizar una tarea correctamente', () async {
        final model = TaskModel(
          id: 1,
          userId: 1,
          title: 'Tarea Actualizada',
          description: 'Descripción actualizada',
          isDone: true,
        );

        when(mockDataSource.updateTask(any)).thenAnswer((_) async => true);

        await repository.updateTask(model);

        verify(mockDataSource.updateTask(any)).called(1);
      });
    });

    group('deleteTask', () {
      test('debe eliminar una tarea correctamente', () async {
        const taskId = 1;

        when(mockDataSource.deleteTask(taskId)).thenAnswer((_) async => true);

        await repository.deleteTask(taskId);

        verify(mockDataSource.deleteTask(taskId)).called(1);
      });
    });
  });
}
