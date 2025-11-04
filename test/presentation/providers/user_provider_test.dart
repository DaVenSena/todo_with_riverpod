import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/app/app_prefs.dart';
import 'package:todo_riverpod/domain/models/users.dart';
import 'package:todo_riverpod/domain/usecases/auth/sign_in_usecase.dart';
import 'package:todo_riverpod/domain/usecases/auth/sign_up_usecase.dart';
import 'package:todo_riverpod/presentation/providers/user_provider.dart';

import 'user_provider_test.mocks.dart';

@GenerateMocks([SignInUsecase, SignUpUsecase, AppPrefs])
void main() {
  late MockSignInUsecase mockSignInUsecase;
  late MockSignUpUsecase mockSignUpUsecase;
  late MockAppPrefs mockAppPrefs;

  setUp(() {
    mockSignInUsecase = MockSignInUsecase();
    mockSignUpUsecase = MockSignUpUsecase();
    mockAppPrefs = MockAppPrefs();
  });

  ProviderContainer createContainer() {
    return ProviderContainer(
      overrides: [
        signInUsecaseProvider.overrideWithValue(mockSignInUsecase),
        signUpUsecaseProvider.overrideWithValue(mockSignUpUsecase),
        appPrefsProvider.overrideWithValue(mockAppPrefs),
      ],
    );
  }

  group('UserNotifier', () {
    test('debe iniciar con estado UserInitial', () {
      final container = createContainer();
      final state = container.read(userProvider);

      expect(state, isA<UserInitial>());
      container.dispose();
    });

    test('debe retornar error cuando las credenciales están vacías', () async {
      final container = createContainer();

      await container.read(userProvider.notifier).signIn('', '');

      final state = container.read(userProvider);
      expect(state, isA<UserError>());
      expect((state as UserError).message,
          'Usuario y contraseña son requeridos');

      container.dispose();
    });

    test('debe iniciar sesión correctamente con credenciales válidas',
        () async {
      final container = createContainer();
      final user = UserModel(id: 1, name: 'testuser', password: 'password123');

      when(mockSignInUsecase('testuser', 'password123'))
          .thenAnswer((_) async => user);
      when(mockAppPrefs.setUser(user)).thenAnswer((_) async => {});

      await container.read(userProvider.notifier).signIn('testuser', 'password123');

      final state = container.read(userProvider);
      expect(state, isA<UserAuthenticated>());
      expect((state as UserAuthenticated).user.name, 'testuser');

      verify(mockSignInUsecase('testuser', 'password123')).called(1);
      verify(mockAppPrefs.setUser(user)).called(1);

      container.dispose();
    });

    test('debe retornar error con credenciales incorrectas', () async {
      final container = createContainer();

      when(mockSignInUsecase('testuser', 'wrongpassword'))
          .thenAnswer((_) async => null);

      await container.read(userProvider.notifier).signIn('testuser', 'wrongpassword');

      final state = container.read(userProvider);
      expect(state, isA<UserError>());
      expect((state as UserError).message, 'Usuario o contraseña incorrectos');

      container.dispose();
    });

    test('debe registrar un nuevo usuario correctamente', () async {
      final container = createContainer();
      final user = UserModel(id: 1, name: 'newuser', password: 'password123');

      when(mockSignUpUsecase('newuser', 'password123'))
          .thenAnswer((_) async => user);
      when(mockAppPrefs.setUser(user)).thenAnswer((_) async => {});

      await container.read(userProvider.notifier).signUp('newuser', 'password123');

      final state = container.read(userProvider);
      expect(state, isA<UserAuthenticated>());
      expect((state as UserAuthenticated).user.name, 'newuser');

      verify(mockSignUpUsecase('newuser', 'password123')).called(1);
      verify(mockAppPrefs.setUser(user)).called(1);

      container.dispose();
    });

    test('debe retornar error cuando la contraseña es muy corta', () async {
      final container = createContainer();

      await container.read(userProvider.notifier).signUp('newuser', '12345');

      final state = container.read(userProvider);
      expect(state, isA<UserError>());
      expect((state as UserError).message,
          'La contraseña debe tener al menos 6 caracteres');

      container.dispose();
    });

    test('debe cerrar sesión correctamente', () async {
      final container = createContainer();
      final user = UserModel(id: 1, name: 'testuser', password: 'password123');

      when(mockSignInUsecase('testuser', 'password123'))
          .thenAnswer((_) async => user);
      when(mockAppPrefs.setUser(user)).thenAnswer((_) async => {});

      await container.read(userProvider.notifier).signIn('testuser', 'password123');
      expect(container.read(userProvider), isA<UserAuthenticated>());

      container.read(userProvider.notifier).signOut();
      expect(container.read(userProvider), isA<UserInitial>());

      container.dispose();
    });

    test('debe limpiar el error correctamente', () async {
      final container = createContainer();

      await container.read(userProvider.notifier).signIn('', '');
      expect(container.read(userProvider), isA<UserError>());

      container.read(userProvider.notifier).clearError();
      expect(container.read(userProvider), isA<UserInitial>());

      container.dispose();
    });
  });
}

