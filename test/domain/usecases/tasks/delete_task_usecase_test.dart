import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/domain/repositories/tasks/tasks_repo.dart';
import 'package:todo_riverpod/domain/usecases/tasks/delete_task_usecase.dart';

import 'delete_task_usecase_test.mocks.dart';

@GenerateMocks([TasksRepository])
void main() {
  late DeleteTaskUsecaseImpl usecase;
  late MockTasksRepository mockRepository;

  setUp(() {
    mockRepository = MockTasksRepository();
    usecase = DeleteTaskUsecaseImpl(tasksRepository: mockRepository);
  });

  group('DeleteTaskUsecase', () {
    test('debe eliminar una tarea correctamente', () async {
      const taskId = 1;

      when(mockRepository.deleteTask(taskId)).thenAnswer((_) async => {});

      await usecase.call(taskId);

      verify(mockRepository.deleteTask(taskId)).called(1);
    });

    test('debe propagar excepciones del repositorio', () async {
      const taskId = 1;

      when(mockRepository.deleteTask(taskId))
          .thenThrow(Exception('Error al eliminar tarea'));

      expect(
        () => usecase.call(taskId),
        throwsA(isA<Exception>()),
      );
    });
  });
}

