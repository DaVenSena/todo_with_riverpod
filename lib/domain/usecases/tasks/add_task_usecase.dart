import 'package:flutter_riverpod/flutter_riverpod.dart' show Provider;
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/domain/repositories/tasks/task_repo_provider.dart';
import 'package:todo_riverpod/domain/repositories/tasks/tasks_repo.dart';

abstract class AddTaskUsecase {
  Future<void> call(TaskModel task);
}

class AddTaskUsecaseImpl implements AddTaskUsecase {
  final TasksRepository tasksRepository;

  AddTaskUsecaseImpl({required this.tasksRepository});

  @override
  Future<void> call(TaskModel task) async {
    return await tasksRepository.addTask(task);
  }
}

final addTaskUsecaseProvider = Provider<AddTaskUsecase>((ref) {
  final repository = ref.watch(tasksRepositoryProvider);
  return AddTaskUsecaseImpl(tasksRepository: repository);
});
