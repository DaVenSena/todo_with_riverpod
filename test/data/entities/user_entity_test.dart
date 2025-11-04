import 'package:flutter_test/flutter_test.dart';
import 'package:todo_riverpod/data/entities/user.dart';

void main() {
  group('UserEntity', () {
    test('debe crear una UserEntity correctamente', () {
      final entity = UserEntity(
        id: 1,
        name: 'testuser',
        password: 'password123',
      );

      expect(entity.id, 1);
      expect(entity.name, 'testuser');
      expect(entity.password, 'password123');
    });

    test('debe convertir UserEntity a JSON correctamente', () {
      final entity = UserEntity(
        id: 1,
        name: 'testuser',
        password: 'password123',
      );

      final json = entity.toJson();

      expect(json['id'], 1);
      expect(json['name'], 'testuser');
      expect(json['password'], 'password123');
    });

    test('debe crear UserEntity desde JSON correctamente', () {
      final json = {
        'id': 1,
        'name': 'testuser',
        'password': 'password123',
      };

      final entity = UserEntity.fromJson(json);

      expect(entity.id, 1);
      expect(entity.name, 'testuser');
      expect(entity.password, 'password123');
    });

    test('debe permitir crear UserEntity sin id', () {
      final entity = UserEntity(
        name: 'testuser',
        password: 'password123',
      );

      expect(entity.id, isNull);
      expect(entity.name, 'testuser');
      expect(entity.password, 'password123');
    });

    test('debe serializar y deserializar correctamente', () {
      final original = UserEntity(
        id: 1,
        name: 'testuser',
        password: 'password123',
      );

      final json = original.toJson();
      final deserialized = UserEntity.fromJson(json);

      expect(deserialized.id, original.id);
      expect(deserialized.name, original.name);
      expect(deserialized.password, original.password);
    });
  });
}

