import 'package:flutter_riverpod/flutter_riverpod.dart' show Provider;
import 'package:todo_riverpod/data/data_source/base_datasource.dart';
import 'package:todo_riverpod/data/repository/tasks_repo_impl.dart';
import 'package:todo_riverpod/domain/repositories/tasks/tasks_repo.dart';

final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  final dataSource = ref.watch(localDataSourceProvider);
  return TasksRepoImpl(dataSource: dataSource);
});
