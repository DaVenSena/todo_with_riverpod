import 'package:flutter_riverpod/flutter_riverpod.dart' show Provider;
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/domain/repositories/tasks/task_repo_provider.dart';
import 'package:todo_riverpod/domain/repositories/tasks/tasks_repo.dart';

abstract class UpdateTaskUsecase {
  Future<void> call(TaskModel task);
}

class UpdateTaskUsecaseImpl implements UpdateTaskUsecase {
  final TasksRepository tasksRepository;

  UpdateTaskUsecaseImpl({required this.tasksRepository});

  @override
  Future<void> call(TaskModel task) async {
    return await tasksRepository.updateTask(task);
  }
}

final updateTaskUsecaseProvider = Provider<UpdateTaskUsecase>((ref) {
  final repository = ref.watch(tasksRepositoryProvider);
  return UpdateTaskUsecaseImpl(tasksRepository: repository);
});
