import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/domain/models/users.dart';
import 'package:todo_riverpod/domain/repositories/users/users_repo.dart';
import 'package:todo_riverpod/domain/usecases/auth/sign_up_usecase.dart';

import 'sign_up_usecase_test.mocks.dart';

@GenerateMocks([UsersRepository])
void main() {
  late SignUpUsecaseImpl usecase;
  late MockUsersRepository mockRepository;

  setUp(() {
    mockRepository = MockUsersRepository();
    usecase = SignUpUsecaseImpl(usersRepository: mockRepository);
  });

  group('SignUpUsecase', () {
    test('debe registrar un nuevo usuario correctamente', () async {
      const username = 'newuser';
      const password = 'password123';
      final expectedUser = UserModel(
        id: 1,
        name: username,
        password: password,
      );

      when(mockRepository.signUp(username, password))
          .thenAnswer((_) async => expectedUser);

      final result = await usecase.call(username, password);

      expect(result, isNotNull);
      expect(result?.id, 1);
      expect(result?.name, username);
      verify(mockRepository.signUp(username, password)).called(1);
    });

    test('debe retornar null si el usuario ya existe', () async {
      const username = 'existinguser';
      const password = 'password123';

      when(mockRepository.signUp(username, password))
          .thenAnswer((_) async => null);

      final result = await usecase.call(username, password);

      expect(result, isNull);
      verify(mockRepository.signUp(username, password)).called(1);
    });

    test('debe propagar excepciones del repositorio', () async {
      const username = 'newuser';
      const password = 'password123';

      when(mockRepository.signUp(username, password))
          .thenThrow(Exception('Error al crear usuario'));

      expect(
        () => usecase.call(username, password),
        throwsA(isA<Exception>()),
      );
    });
  });
}

