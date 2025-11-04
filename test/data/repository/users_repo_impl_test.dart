import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/data/data_source/base_datasource.dart';
import 'package:todo_riverpod/data/entities/user.dart';
import 'package:todo_riverpod/data/repository/users_repo_impl.dart';

import 'users_repo_impl_test.mocks.dart';

@GenerateMocks([BaseDataSource])
void main() {
  late UsersRepoImpl repository;
  late MockBaseDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockBaseDataSource();
    repository = UsersRepoImpl(dataSource: mockDataSource);
  });

  group('UsersRepoImpl', () {
    group('signIn', () {
      test('debe iniciar sesión correctamente con credenciales válidas',
          () async {
        const username = 'testuser';
        const password = 'password123';
        final entity = UserEntity(
          id: 1,
          name: username,
          password: password,
        );

        when(mockDataSource.signIn(username)).thenAnswer((_) async => entity);

        final result = await repository.signIn(username, password);

        expect(result, isNotNull);
        expect(result?.id, 1);
        expect(result?.name, username);
        expect(result?.password, password);
        verify(mockDataSource.signIn(username)).called(1);
      });

      test('debe retornar null cuando el usuario no existe', () async {
        const username = 'nonexistent';
        const password = 'password123';

        when(mockDataSource.signIn(username)).thenAnswer((_) async => null);

        final result = await repository.signIn(username, password);

        expect(result, isNull);
        verify(mockDataSource.signIn(username)).called(1);
      });

      test('debe retornar null cuando la contraseña es incorrecta', () async {
        const username = 'testuser';
        const correctPassword = 'password123';
        const wrongPassword = 'wrongpassword';
        final entity = UserEntity(
          id: 1,
          name: username,
          password: correctPassword,
        );

        when(mockDataSource.signIn(username)).thenAnswer((_) async => entity);

        final result = await repository.signIn(username, wrongPassword);

        expect(result, isNull);
        verify(mockDataSource.signIn(username)).called(1);
      });
    });

    group('signUp', () {
      test('debe registrar un nuevo usuario correctamente', () async {
        const username = 'newuser';
        const password = 'password123';
        final entity = UserEntity(
          id: 1,
          name: username,
          password: password,
        );

        when(mockDataSource.signUp(username, password))
            .thenAnswer((_) async => entity);

        final result = await repository.signUp(username, password);

        expect(result, isNotNull);
        expect(result?.id, 1);
        expect(result?.name, username);
        verify(mockDataSource.signUp(username, password)).called(1);
      });

      test('debe retornar null cuando el usuario ya existe', () async {
        const username = 'existinguser';
        const password = 'password123';

        when(mockDataSource.signUp(username, password))
            .thenAnswer((_) async => null);

        final result = await repository.signUp(username, password);

        expect(result, isNull);
        verify(mockDataSource.signUp(username, password)).called(1);
      });
    });
  });
}

