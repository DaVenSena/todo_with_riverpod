import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/domain/models/users.dart';
import 'package:todo_riverpod/presentation/providers/tasks_provider.dart';
import 'package:todo_riverpod/presentation/providers/user_provider.dart';
import 'package:todo_riverpod/presentation/views/home/home_screen.dart';

import 'home_screen_test.mocks.dart';

@GenerateMocks([TasksNotifier, UserNotifier])
void main() {
  late MockTasksNotifier mockTasksNotifier;
  late MockUserNotifier mockUserNotifier;

  setUp(() {
    mockTasksNotifier = MockTasksNotifier();
    mockUserNotifier = MockUserNotifier();
  });

  Widget createHomeScreen({List<TaskModel>? tasks}) {
    final tasksList =
        tasks ??
        [
          TaskModel(
            id: 1,
            userId: 1,
            title: 'Tarea 1',
            description: 'Descripción 1',
            isDone: false,
          ),
          TaskModel(
            id: 2,
            userId: 1,
            title: 'Tarea 2',
            description: 'Descripción 2',
            isDone: true,
          ),
        ];

    return ProviderScope(
      overrides: [
        tasksNotifierProvider.overrideWith(() {
          when(mockTasksNotifier.build()).thenAnswer((_) async => tasksList);
          return mockTasksNotifier;
        }),
        userProvider.overrideWith(() {
          when(mockUserNotifier.build()).thenReturn(
            UserAuthenticated(
              UserModel(id: 1, name: 'Test User', password: 'password'),
            ),
          );
          return mockUserNotifier;
        }),
      ],
      child: MaterialApp(home: const HomeScreen()),
    );
  }

  group('HomeScreen Widget Tests', () {
    testWidgets('debe mostrar el título de la app', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      expect(find.text('Mis Tareas'), findsOneWidget);
    });

    testWidgets('debe mostrar el nombre del usuario', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      expect(find.text('Hola, Test User 👋'), findsOneWidget);
    });

    testWidgets('debe mostrar el botón de cerrar sesión', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.logout), findsOneWidget);
    });

    testWidgets('debe mostrar el FAB para agregar tareas', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('debe mostrar lista vacía cuando no hay tareas', (
      tester,
    ) async {
      await tester.pumpWidget(createHomeScreen(tasks: []));
      await tester.pumpAndSettle();

      expect(find.text('No hay tareas todavía'), findsOneWidget);
      expect(find.text('Toca el botón + para crear una'), findsOneWidget);
    });

    testWidgets('debe mostrar la lista de tareas', (tester) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      expect(find.text('Tarea 1'), findsOneWidget);
      expect(find.text('Descripción 1'), findsOneWidget);
      expect(find.text('Tarea 2'), findsOneWidget);
      expect(find.text('Descripción 2'), findsOneWidget);
    });

    testWidgets('debe mostrar botones de eliminar en cada tarea', (
      tester,
    ) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.delete), findsNWidgets(2));
    });

    testWidgets('debe mostrar diálogo de confirmación al cerrar sesión', (
      tester,
    ) async {
      await tester.pumpWidget(createHomeScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.logout));
      await tester.pumpAndSettle();

      expect(find.text('Cerrar sesión'), findsNWidgets(2));
      expect(
        find.text('¿Estás seguro de que quieres cerrar sesión?'),
        findsOneWidget,
      );
      expect(find.text('Cancelar'), findsOneWidget);
    });
  });
}
