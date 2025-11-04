# 📊 Diagrama de Arquitectura de Tests

## Flujo de Testing en la Aplicación

```
┌─────────────────────────────────────────────────────────────────┐
│                        USUARIO FINAL                             │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│                   TESTS DE INTEGRACIÓN                           │
│                  (integration_test/)                             │
│                                                                  │
│  ✓ Flujo completo de registro, login y gestión de tareas       │
│  ✓ Validaciones de formularios                                  │
│  ✓ Navegación entre pantallas                                   │
│  ✓ Persistencia de datos                                        │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│                  CAPA DE PRESENTACIÓN                            │
│                (presentation/)                                   │
│                                                                  │
│  ┌──────────────────┐      ┌──────────────────┐                │
│  │   WIDGETS        │      │   PROVIDERS       │                │
│  │  ✓ HomeScreen    │      │  ✓ UserNotifier   │                │
│  │  ✓ SignInScreen  │◄────►│  ✓ TasksNotifier  │                │
│  │  ✓ AddTaskScreen │      │  ✓ TaskProvider   │                │
│  └────────┬─────────┘      └─────────┬─────────┘                │
│           │                          │                           │
│           │  Test Widgets            │  Test Providers          │
│           │  (8 tests)               │  (11 tests)              │
└───────────┴──────────────────────────┴──────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│                   CAPA DE DOMINIO                                │
│                  (domain/)                                       │
│                                                                  │
│  ┌──────────────────┐      ┌──────────────────┐                │
│  │   USE CASES      │      │   MODELS          │                │
│  │  ✓ SignIn        │      │  ✓ TaskModel      │                │
│  │  ✓ SignUp        │◄────►│  ✓ UserModel      │                │
│  │  ✓ AddTask       │      │                   │                │
│  │  ✓ GetTasks      │      └─────────┬─────────┘                │
│  │  ✓ UpdateTask    │                │                           │
│  │  ✓ DeleteTask    │                │  Test Models             │
│  └────────┬─────────┘                │  (12 tests)              │
│           │                          │                           │
│           │  Test UseCases           │                           │
│           │  (15 tests)              │                           │
│           │                          │                           │
│           │  ┌───────────────────────┴──────────────┐           │
│           └─►│   REPOSITORIES (Interfaces)          │           │
│              │   ✓ TasksRepository                  │           │
│              │   ✓ UsersRepository                  │           │
│              └───────────────────┬──────────────────┘           │
└────────────────────────────────┴─────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│                   CAPA DE DATOS                                  │
│                  (data/)                                         │
│                                                                  │
│  ┌──────────────────┐      ┌──────────────────┐                │
│  │  REPOSITORIES    │      │   ENTITIES        │                │
│  │  (Implementación)│      │  ✓ TaskEntity     │                │
│  │  ✓ TasksRepoImpl │◄────►│  ✓ UserEntity     │                │
│  │  ✓ UsersRepoImpl │      │                   │                │
│  └────────┬─────────┘      └─────────┬─────────┘                │
│           │                          │                           │
│           │  Test Repositories       │  Test Entities           │
│           │  (9 tests)               │  (11 tests)              │
│           │                          │                           │
│           │  ┌───────────────────────┴──────────────┐           │
│           └─►│   DATA SOURCES                       │           │
│              │   ✓ BaseDataSource (SQLite)          │           │
│              │   ✓ AppPrefs (SharedPreferences)     │           │
│              └──────────────────────────────────────┘           │
└─────────────────────────────────────────────────────────────────┘
```

## Cobertura de Tests por Capa

```
┌─────────────────────────────────────────────────────────────────┐
│                    COBERTURA DE TESTS                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  Presentación (Widgets)        █████░░░░░  50% (8 tests)       │
│  Presentación (Providers)      ██████████  100% (11 tests)     │
│  Dominio (Models)              ██████████  100% (12 tests)     │
│  Dominio (Use Cases)           ██████████  100% (15 tests)     │
│  Datos (Repositories)          ██████████  100% (9 tests)      │
│  Datos (Entities)              ██████████  100% (11 tests)     │
│  Integración                   ████████░░  80% (5 tests)       │
│                                                                  │
│  TOTAL: ~85% de cobertura (71 tests)                           │
└─────────────────────────────────────────────────────────────────┘
```

## Tipos de Tests y su Propósito

### 🔬 Tests Unitarios (66 tests)

```
┌──────────────────────────────────────────────────────────────┐
│  PROPÓSITO: Verificar que cada componente funcione de       │
│             manera aislada y correcta.                       │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  • Models & Entities: Conversión de datos, serialización    │
│  • Use Cases: Lógica de negocio, validaciones              │
│  • Repositories: Acceso a datos, transformaciones           │
│  • Providers: Manejo de estado, reactividad                 │
│                                                              │
│  CARACTERÍSTICAS:                                            │
│  ✓ Rápidos (segundos)                                       │
│  ✓ Aislados (usan mocks)                                    │
│  ✓ Determinísticos (siempre mismo resultado)               │
│  ✓ Fáciles de debuggear                                     │
└──────────────────────────────────────────────────────────────┘
```

### 🔗 Tests de Integración (5 tests)

```
┌──────────────────────────────────────────────────────────────┐
│  PROPÓSITO: Verificar que los componentes trabajen bien     │
│             juntos en escenarios reales de usuario.          │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  • Flujos completos de usuario                              │
│  • Navegación entre pantallas                               │
│  • Persistencia de datos real                               │
│  • Interacciones con UI                                     │
│                                                              │
│  CARACTERÍSTICAS:                                            │
│  ✓ Más lentos (minutos)                                     │
│  ✓ Usan sistema real (DB, storage)                         │
│  ✓ Simulan comportamiento de usuario                       │
│  ✓ Detectan problemas de integración                       │
└──────────────────────────────────────────────────────────────┘
```

## Flujo de Ejecución de Tests

```
  DESARROLLO              TESTS                    RESULTADO
┌──────────────┐      ┌──────────────┐         ┌──────────────┐
│              │      │              │         │              │
│  Escribir    │─────►│  Ejecutar    │────────►│  Tests       │
│  Código      │      │  Tests       │         │  PASAN ✓     │
│              │      │              │         │              │
└──────┬───────┘      └──────────────┘         └──────────────┘
       │                                                │
       │  Tests fallan? ✗                             │
       │                                               │
       ▼                                               ▼
┌──────────────┐                              ┌──────────────┐
│              │                              │              │
│  Corregir    │                              │  Commit      │
│  Errores     │                              │  Código      │
│              │                              │              │
└──────┬───────┘                              └──────────────┘
       │                                               │
       └───────────────────┐                          │
                          │                          │
                          ▼                          ▼
                    ┌──────────────┐         ┌──────────────┐
                    │              │         │              │
                    │  Re-ejecutar │         │  CI/CD       │
                    │  Tests       │         │  Pipeline    │
                    │              │         │              │
                    └──────────────┘         └──────────────┘
```

## Pirámide de Testing

```
                           ┌──────────┐
                          ╱            ╲
                         ╱   E2E/UI     ╲      ← 5 tests
                        ╱  (Integración) ╲       (Lentos)
                       ╱                  ╲
                      ╱────────────────────╲
                     ╱                      ╲
                    ╱   Integration Tests   ╲
                   ╱    (Providers/Repos)    ╲  ← 20 tests
                  ╱                            ╲   (Medianos)
                 ╱──────────────────────────────╲
                ╱                                ╲
               ╱      Unit Tests                  ╲
              ╱   (Models, UseCases, Entities)     ╲ ← 46 tests
             ╱                                      ╲  (Rápidos)
            ╱────────────────────────────────────────╲
           └──────────────────────────────────────────┘

  PRINCIPIO: Más tests unitarios (rápidos y específicos),
             menos tests de integración (lentos pero completos)
```

## Convenciones de Nomenclatura

```
test/
  └── <capa>/
      └── <componente>/
          └── <nombre>_test.dart

Ejemplo:
  test/
    └── domain/
        └── usecases/
            └── auth/
                └── sign_in_usecase_test.dart

Estructura de cada test:
  ✓ Nombre del archivo termina en _test.dart
  ✓ Nombre del test es descriptivo: "debe hacer X cuando Y"
  ✓ Tests agrupados con group()
  ✓ setUp() y tearDown() para configuración común
  ✓ Usar mocks para dependencias externas
```

## Dependencias entre Tests

```
┌─────────────────────────────────────────────────────────────┐
│                   NO HAY DEPENDENCIAS                        │
│                                                              │
│  Cada test es independiente y puede ejecutarse solo:        │
│                                                              │
│  ✓ Test A no depende de Test B                             │
│  ✓ Orden de ejecución no importa                           │
│  ✓ Estado limpio antes de cada test                        │
│  ✓ Mocks frescos en cada test                              │
│                                                              │
│  VENTAJAS:                                                   │
│  • Ejecución paralela                                       │
│  • Debugging más fácil                                      │
│  • Tests más confiables                                     │
│  • Menos falsos positivos                                   │
└─────────────────────────────────────────────────────────────┘
```

## Ciclo de Vida de un Test

```
1. SETUP                    ┌──────────────────┐
   - Crear mocks            │  Preparación     │
   - Configurar estado      │  (setUp)         │
   - Inicializar objetos    └────────┬─────────┘
                                     │
2. ARRANGE                           ▼
   - Configurar condiciones ┌──────────────────┐
   - Definir expectativas   │  Configuración   │
   - Preparar datos        │  (Arrange)       │
                          └────────┬─────────┘
3. ACT                              │
   - Ejecutar la función            ▼
   - Llamar al método      ┌──────────────────┐
                          │  Ejecución       │
4. ASSERT                  │  (Act)           │
   - Verificar resultado   └────────┬─────────┘
   - Comprobar estado              │
   - Validar interacciones         ▼
                          ┌──────────────────┐
5. TEARDOWN                │  Verificación    │
   - Limpiar recursos      │  (Assert)        │
   - Restablecer estado    └────────┬─────────┘
                                   │
                                   ▼
                          ┌──────────────────┐
                          │  Limpieza        │
                          │  (tearDown)      │
                          └──────────────────┘
```

## Herramientas Utilizadas

```
┌────────────────────────────────────────────────────────┐
│  HERRAMIENTA          │  PROPÓSITO                    │
├───────────────────────┼───────────────────────────────┤
│  flutter_test         │  Framework de testing         │
│  mockito              │  Generación de mocks          │
│  build_runner         │  Generación de código         │
│  integration_test     │  Tests end-to-end             │
│  flutter_riverpod     │  Tests de estado              │
│  lcov/genhtml         │  Reportes de cobertura        │
└────────────────────────────────────────────────────────┘
```

## Métricas de Calidad

```
┌─────────────────────────────────────────────────────────┐
│  MÉTRICA                │  VALOR ACTUAL  │  OBJETIVO   │
├─────────────────────────┼────────────────┼─────────────┤
│  Cobertura de código    │     ~85%       │    >80%     │
│  Tests unitarios        │      66        │     -       │
│  Tests de integración   │       5        │     -       │
│  Tiempo de ejecución    │   ~20 seg      │   <30 seg   │
│  Tests que fallan       │       0        │      0      │
└─────────────────────────────────────────────────────────┘
```

## Próximos Pasos

```
COMPLETADO ✓
├─ Tests de modelos
├─ Tests de entities
├─ Tests de use cases
├─ Tests de repositories
├─ Tests de providers
└─ Tests de integración básicos

FUTURO (Opcional)
├─ Tests de todos los widgets
├─ Tests de performance
├─ Tests de accesibilidad
├─ Golden tests (snapshot UI)
├─ Tests de estrés
└─ Tests de seguridad
```

