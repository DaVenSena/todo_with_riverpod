import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/domain/repositories/tasks/tasks_repo.dart';
import 'package:todo_riverpod/domain/usecases/tasks/update_task_usecase.dart';

import 'update_task_usecase_test.mocks.dart';

@GenerateMocks([TasksRepository])
void main() {
  late UpdateTaskUsecaseImpl usecase;
  late MockTasksRepository mockRepository;

  setUp(() {
    mockRepository = MockTasksRepository();
    usecase = UpdateTaskUsecaseImpl(tasksRepository: mockRepository);
  });

  group('UpdateTaskUsecase', () {
    test('debe actualizar una tarea correctamente', () async {
      final task = TaskModel(
        id: 1,
        userId: 1,
        title: 'Tarea Actualizada',
        description: 'Descripción actualizada',
        isDone: true,
      );

      when(mockRepository.updateTask(task)).thenAnswer((_) async => {});

      await usecase.call(task);

      verify(mockRepository.updateTask(task)).called(1);
    });

    test('debe propagar excepciones del repositorio', () async {
      final task = TaskModel(
        id: 1,
        userId: 1,
        title: 'Tarea Actualizada',
        description: 'Descripción actualizada',
      );

      when(mockRepository.updateTask(task))
          .thenThrow(Exception('Error al actualizar tarea'));

      expect(
        () => usecase.call(task),
        throwsA(isA<Exception>()),
      );
    });
  });
}

