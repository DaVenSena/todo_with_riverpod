import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:todo_riverpod/app/app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Flujo completo de la aplicación', () {
    testWidgets('Flujo de registro, login y gestión de tareas',
        (WidgetTester tester) async {
      await tester.pumpWidget(const ProviderScope(child: App()));
      await tester.pumpAndSettle();

      expect(find.text('Bienvenido'), findsOneWidget);

      await tester.tap(find.text('¿No tienes cuenta? Regístrate'));
      await tester.pumpAndSettle();

      final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final username = 'testuser_$timestamp';
      const password = 'password123';

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Usuario'),
        username,
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Contraseña'),
        password,
      );

      await tester.tap(find.text('Registrarse'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      expect(find.text('Mis Tareas'), findsOneWidget);
      expect(find.text('Hola, $username 👋'), findsOneWidget);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Escribe el título de la tarea'),
        'Mi Primera Tarea',
      );
      await tester.enterText(
        find.widgetWithText(
            TextFormField, 'Describe los detalles de la tarea'),
        'Esta es una descripción de prueba',
      );

      await tester.tap(find.text('Guardar Tarea'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      expect(find.text('Mi Primera Tarea'), findsOneWidget);
      expect(find.text('Esta es una descripción de prueba'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.logout));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Cerrar sesión').last);
      await tester.pumpAndSettle();

      expect(find.text('Bienvenido'), findsOneWidget);
    });

    testWidgets('Validación de campos vacíos en login',
        (WidgetTester tester) async {
      await tester.pumpWidget(const ProviderScope(child: App()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Iniciar Sesión'));
      await tester.pumpAndSettle();

      expect(find.text('Por favor ingresa tu usuario'), findsOneWidget);
      expect(find.text('Por favor ingresa tu contraseña'), findsOneWidget);
    });

    testWidgets('Validación de contraseña corta en registro',
        (WidgetTester tester) async {
      await tester.pumpWidget(const ProviderScope(child: App()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('¿No tienes cuenta? Regístrate'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Usuario'),
        'testuser',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Contraseña'),
        '12345',
      );

      await tester.tap(find.text('Registrarse'));
      await tester.pumpAndSettle();

      expect(
        find.text('La contraseña debe tener al menos 6 caracteres'),
        findsOneWidget,
      );
    });
  });

  group('Gestión de tareas', () {
    testWidgets('Crear y eliminar una tarea', (WidgetTester tester) async {
      await tester.pumpWidget(const ProviderScope(child: App()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('¿No tienes cuenta? Regístrate'));
      await tester.pumpAndSettle();

      final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final username = 'testuser_$timestamp';
      const password = 'password123';

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Usuario'),
        username,
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Contraseña'),
        password,
      );

      await tester.tap(find.text('Registrarse'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Escribe el título de la tarea'),
        'Tarea para eliminar',
      );
      await tester.enterText(
        find.widgetWithText(
            TextFormField, 'Describe los detalles de la tarea'),
        'Esta tarea será eliminada',
      );

      await tester.tap(find.text('Guardar Tarea'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      expect(find.text('Tarea para eliminar'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.delete).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      expect(find.text('Tarea para eliminar'), findsNothing);
      expect(find.text('No hay tareas todavía'), findsOneWidget);
    });

    testWidgets('Validación de campos en crear tarea',
        (WidgetTester tester) async {
      await tester.pumpWidget(const ProviderScope(child: App()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('¿No tienes cuenta? Regístrate'));
      await tester.pumpAndSettle();

      final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final username = 'testuser_$timestamp';
      const password = 'password123';

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Usuario'),
        username,
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Contraseña'),
        password,
      );

      await tester.tap(find.text('Registrarse'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Guardar Tarea'));
      await tester.pumpAndSettle();

      expect(find.text('El título es requerido'), findsOneWidget);
      expect(find.text('La descripción es requerida'), findsOneWidget);
    });
  });
}

