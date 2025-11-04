import 'package:flutter_riverpod/flutter_riverpod.dart' show Provider;
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/domain/repositories/tasks/task_repo_provider.dart';
import 'package:todo_riverpod/domain/repositories/tasks/tasks_repo.dart';

abstract class GetTasksUsecase {
  Future<List<TaskModel>> call(int userId);
}

class GetTasksUsecaseImpl implements GetTasksUsecase {
  final TasksRepository tasksRepository;

  GetTasksUsecaseImpl({required this.tasksRepository});

  @override
  Future<List<TaskModel>> call(int userId) async {
    return await tasksRepository.getTasks(userId);
  }
}

final getTasksUsecaseProvider = Provider<GetTasksUsecase>((ref) {
  final repository = ref.watch(tasksRepositoryProvider);
  return GetTasksUsecaseImpl(tasksRepository: repository);
});
