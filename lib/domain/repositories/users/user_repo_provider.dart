import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_riverpod/data/data_source/base_datasource.dart';
import 'package:todo_riverpod/data/repository/users_repo_impl.dart';
import 'package:todo_riverpod/domain/repositories/users/users_repo.dart';

final usersRepositoryProvider = Provider<UsersRepository>((ref) {
  final dataSource = ref.watch(localDataSourceProvider);
  return UsersRepoImpl(dataSource: dataSource);
});
