import 'package:flutter_riverpod/flutter_riverpod.dart'
    show
        ProviderListenableSelect,
        AsyncNotifier,
        AsyncNotifierProvider,
        AsyncValue;
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/domain/usecases/tasks/add_task_usecase.dart';
import 'package:todo_riverpod/domain/usecases/tasks/delete_task_usecase.dart';
import 'package:todo_riverpod/domain/usecases/tasks/get_tasks_usecase.dart';
import 'package:todo_riverpod/domain/usecases/tasks/update_task_usecase.dart';
import 'package:todo_riverpod/presentation/providers/user_provider.dart';

class TasksNotifier extends AsyncNotifier<List<TaskModel>> {
  @override
  Future<List<TaskModel>> build() async {
    final userId = _userId;
    if (userId == null) return [];
    return await _getTasksUsecase(userId);
  }

  int? get _userId => ref.read(
    userProvider.select(
      (state) => (state is UserAuthenticated) ? state.user.id! : null,
    ),
  );
  GetTasksUsecase get _getTasksUsecase => ref.read(getTasksUsecaseProvider);
  AddTaskUsecase get _addTaskUsecase => ref.read(addTaskUsecaseProvider);
  UpdateTaskUsecase get _updateTaskUsecase =>
      ref.read(updateTaskUsecaseProvider);
  DeleteTaskUsecase get _deleteTaskUsecase =>
      ref.read(deleteTaskUsecaseProvider);

  Future<void> getTasks() async {
    final userId = _userId;
    if (userId == null) return;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _getTasksUsecase(userId));
  }

  Future<void> addTask(TaskModel task) async {
    if (_userId == null) return;
    await _addTaskUsecase(task);
    await getTasks();
  }

  Future<void> updateTask(TaskModel task) async {
    if (_userId == null) return;
    await _updateTaskUsecase(task);
    await getTasks();
  }

  Future<void> deleteTask(int id) async {
    if (_userId == null) return;
    await _deleteTaskUsecase(id);
    await getTasks();
  }
}

final tasksNotifierProvider =
    AsyncNotifierProvider<TasksNotifier, List<TaskModel>>(
      () => TasksNotifier(),
    );
