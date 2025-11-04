import 'package:todo_riverpod/data/data_source/base_datasource.dart';
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/domain/repositories/tasks/tasks_repo.dart';

class TasksRepoImpl implements TasksRepository {
  final BaseDataSource dataSource;

  TasksRepoImpl({required this.dataSource});

  @override
  Future<List<TaskModel>> getTasks(int userId) async {
    final tasks = await dataSource.getTasks(userId);
    return tasks.map((task) => TaskModel.fromEntity(task)).toList();
  }

  @override
  Future<bool> addTask(TaskModel task) async {
    return await dataSource.addTask(task.toEntity());
  }

  @override
  Future<void> updateTask(TaskModel task) async {
    await dataSource.updateTask(task.toEntity());
    return;
  }

  @override
  Future<void> deleteTask(int id) async {
    await dataSource.deleteTask(id);
    return;
  }
}
