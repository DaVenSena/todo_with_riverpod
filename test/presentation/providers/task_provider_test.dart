import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/presentation/providers/task_provider.dart';

void main() {
  group('SelectedTaskNotifier', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('debe iniciar con estado null', () {
      final state = container.read(selectedTaskProvider);
      expect(state, isNull);
    });

    test('debe establecer una tarea correctamente', () {
      final task = TaskModel(
        id: 1,
        userId: 1,
        title: 'Test Task',
        description: 'Test Description',
      );

      container.read(selectedTaskProvider.notifier).setTask(task);

      final state = container.read(selectedTaskProvider);
      expect(state, isNotNull);
      expect(state?.id, 1);
      expect(state?.title, 'Test Task');
    });

    test('debe limpiar la tarea seleccionada', () {
      final task = TaskModel(
        id: 1,
        userId: 1,
        title: 'Test Task',
        description: 'Test Description',
      );

      container.read(selectedTaskProvider.notifier).setTask(task);
      expect(container.read(selectedTaskProvider), isNotNull);

      container.read(selectedTaskProvider.notifier).clearTask();
      expect(container.read(selectedTaskProvider), isNull);
    });

    test('debe actualizar la tarea cuando se establece una nueva', () {
      final task1 = TaskModel(
        id: 1,
        userId: 1,
        title: 'Task 1',
        description: 'Description 1',
      );

      final task2 = TaskModel(
        id: 2,
        userId: 1,
        title: 'Task 2',
        description: 'Description 2',
      );

      container.read(selectedTaskProvider.notifier).setTask(task1);
      expect(container.read(selectedTaskProvider)?.id, 1);

      container.read(selectedTaskProvider.notifier).setTask(task2);
      expect(container.read(selectedTaskProvider)?.id, 2);
      expect(container.read(selectedTaskProvider)?.title, 'Task 2');
    });
  });
}
