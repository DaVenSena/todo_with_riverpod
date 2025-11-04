import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/domain/repositories/tasks/tasks_repo.dart';
import 'package:todo_riverpod/domain/usecases/tasks/get_tasks_usecase.dart';

import 'get_tasks_usecase_test.mocks.dart';

@GenerateMocks([TasksRepository])
void main() {
  late GetTasksUsecaseImpl usecase;
  late MockTasksRepository mockRepository;

  setUp(() {
    mockRepository = MockTasksRepository();
    usecase = GetTasksUsecaseImpl(tasksRepository: mockRepository);
  });

  group('GetTasksUsecase', () {
    test('debe obtener las tareas de un usuario', () async {
      final tasks = [
        TaskModel(
          id: 1,
          userId: 1,
          title: 'Tarea 1',
          description: 'Descripción 1',
        ),
        TaskModel(
          id: 2,
          userId: 1,
          title: 'Tarea 2',
          description: 'Descripción 2',
        ),
      ];

      when(mockRepository.getTasks(1)).thenAnswer((_) async => tasks);

      final result = await usecase.call(1);

      expect(result, tasks);
      expect(result.length, 2);
      verify(mockRepository.getTasks(1)).called(1);
    });

    test('debe retornar lista vacía cuando no hay tareas', () async {
      when(mockRepository.getTasks(1)).thenAnswer((_) async => []);

      final result = await usecase.call(1);

      expect(result, isEmpty);
      verify(mockRepository.getTasks(1)).called(1);
    });

    test('debe propagar excepciones del repositorio', () async {
      when(mockRepository.getTasks(1))
          .thenThrow(Exception('Error al obtener tareas'));

      expect(
        () => usecase.call(1),
        throwsA(isA<Exception>()),
      );
    });
  });
}

