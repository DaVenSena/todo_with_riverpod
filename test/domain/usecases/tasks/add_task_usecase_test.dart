import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/domain/repositories/tasks/tasks_repo.dart';
import 'package:todo_riverpod/domain/usecases/tasks/add_task_usecase.dart';

import 'add_task_usecase_test.mocks.dart';

@GenerateMocks([TasksRepository])
void main() {
  late AddTaskUsecaseImpl usecase;
  late MockTasksRepository mockRepository;

  setUp(() {
    mockRepository = MockTasksRepository();
    usecase = AddTaskUsecaseImpl(tasksRepository: mockRepository);
  });

  group('AddTaskUsecase', () {
    test('debe agregar una tarea correctamente', () async {
      final task = TaskModel(
        userId: 1,
        title: 'Nueva Tarea',
        description: 'Descripción de la tarea',
      );

      when(mockRepository.addTask(task)).thenAnswer((_) async => {});

      await usecase.call(task);

      verify(mockRepository.addTask(task)).called(1);
    });

    test('debe propagar excepciones del repositorio', () async {
      final task = TaskModel(
        userId: 1,
        title: 'Nueva Tarea',
        description: 'Descripción de la tarea',
      );

      when(
        mockRepository.addTask(task),
      ).thenThrow(Exception('Error al agregar tarea'));

      expect(() => usecase.call(task), throwsA(isA<Exception>()));
    });
  });
}
