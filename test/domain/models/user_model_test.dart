import 'package:flutter_test/flutter_test.dart';
import 'package:todo_riverpod/data/entities/user.dart';
import 'package:todo_riverpod/domain/models/users.dart';

void main() {
  group('UserModel', () {
    test('debe crear un UserModel correctamente', () {
      final user = UserModel(id: 1, name: 'TestUser', password: 'password123');

      expect(user.id, 1);
      expect(user.name, 'TestUser');
      expect(user.password, 'password123');
    });

    test('debe crear un UserModel desde UserEntity', () {
      final entity = UserEntity(
        id: 1,
        name: 'TestUser',
        password: 'password123',
      );

      final model = UserModel.fromEntity(entity);

      expect(model.id, 1);
      expect(model.name, 'TestUser');
      expect(model.password, 'password123');
    });

    test('debe convertir UserModel a UserEntity', () {
      final model = UserModel(id: 1, name: 'TestUser', password: 'password123');

      final entity = model.toEntity();

      expect(entity.id, 1);
      expect(entity.name, 'TestUser');
      expect(entity.password, 'password123');
    });

    test('debe permitir crear UserModel sin id', () {
      final model = UserModel(name: 'TestUser', password: 'password123');

      expect(model.id, isNull);
      expect(model.name, 'TestUser');
      expect(model.password, 'password123');
    });
  });
}
