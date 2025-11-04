import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/domain/models/users.dart';
import 'package:todo_riverpod/domain/repositories/users/users_repo.dart';
import 'package:todo_riverpod/domain/usecases/auth/sign_in_usecase.dart';

import 'sign_in_usecase_test.mocks.dart';

@GenerateMocks([UsersRepository])
void main() {
  late SignInUsecaseImpl usecase;
  late MockUsersRepository mockRepository;

  setUp(() {
    mockRepository = MockUsersRepository();
    usecase = SignInUsecaseImpl(usersRepository: mockRepository);
  });

  group('SignInUsecase', () {
    test(
      'debe iniciar sesión correctamente con credenciales válidas',
      () async {
        const username = 'testuser';
        const password = 'password123';
        final expectedUser = UserModel(
          id: 1,
          name: username,
          password: password,
        );

        when(
          mockRepository.signIn(username, password),
        ).thenAnswer((_) async => expectedUser);

        final result = await usecase.call(username, password);

        expect(result, isNotNull);
        expect(result?.id, 1);
        expect(result?.name, username);
        verify(mockRepository.signIn(username, password)).called(1);
      },
    );

    test('debe retornar null con credenciales inválidas', () async {
      const username = 'testuser';
      const password = 'wrongpassword';

      when(
        mockRepository.signIn(username, password),
      ).thenAnswer((_) async => null);

      final result = await usecase.call(username, password);

      expect(result, isNull);
      verify(mockRepository.signIn(username, password)).called(1);
    });

    test('debe propagar excepciones del repositorio', () async {
      const username = 'testuser';
      const password = 'password123';

      when(
        mockRepository.signIn(username, password),
      ).thenThrow(Exception('Error de conexión'));

      expect(() => usecase.call(username, password), throwsA(isA<Exception>()));
    });
  });
}
