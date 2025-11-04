# ✅ Lista de Verificación de Tests

Usa esta lista para verificar que todo esté configurado correctamente.

## 📋 Checklist de Instalación

### 1. Archivos de Tests Creados

```bash
# Ejecuta este comando para verificar que todos los archivos existen:
ls -la test/domain/models/
ls -la test/domain/usecases/auth/
ls -la test/domain/usecases/tasks/
ls -la test/data/entities/
ls -la test/data/repository/
ls -la test/presentation/providers/
ls -la test/presentation/views/
ls -la integration_test/
```

**Deberías ver**: 15 archivos de test en total

### 2. Documentación Creada

```bash
# Verifica que existen estos archivos en la raíz:
ls -la | grep -E "(TEST_README|TESTING_SUMMARY|QUICK_START|RESUMEN_TESTS|tests_diagram|VERIFICACION_TESTS)"
```

**Deberías ver**:
- ✅ TEST_README.md
- ✅ TESTING_SUMMARY.md
- ✅ QUICK_START_TESTING.md
- ✅ RESUMEN_TESTS.md
- ✅ tests_diagram.md
- ✅ VERIFICACION_TESTS.md

### 3. Scripts Creados

```bash
# Verifica los scripts:
ls -la | grep -E "(run_tests|run_integration|Makefile)"
```

**Deberías ver**:
- ✅ run_tests.sh
- ✅ run_integration_tests.sh
- ✅ Makefile

### 4. Configuración Actualizada

```bash
# Verifica pubspec.yaml
grep -A 10 "dev_dependencies" pubspec.yaml
```

**Deberías ver**:
- ✅ mockito: ^5.4.4
- ✅ build_runner: ^2.4.12
- ✅ integration_test

## 🔧 Checklist de Configuración

### Paso 1: Instalar Dependencias

```bash
flutter pub get
```

**Resultado esperado**:
```
Running "flutter pub get" in todo_riverpod...
Resolving dependencies...
Got dependencies!
```

✅ Si ves "Got dependencies!" → Continúa
❌ Si hay errores → Verifica tu conexión a internet

### Paso 2: Generar Mocks

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

**Resultado esperado**:
```
[INFO] Generating build script...
[INFO] Generating build script completed...
[INFO] Running build...
[INFO] Running build completed, took 30s
[INFO] Caching finalized dependency graph...
```

**Archivos generados** (deberían aparecer):
- test/domain/usecases/tasks/add_task_usecase_test.mocks.dart
- test/domain/usecases/tasks/get_tasks_usecase_test.mocks.dart
- test/domain/usecases/tasks/update_task_usecase_test.mocks.dart
- test/domain/usecases/tasks/delete_task_usecase_test.mocks.dart
- test/domain/usecases/auth/sign_in_usecase_test.mocks.dart
- test/domain/usecases/auth/sign_up_usecase_test.mocks.dart
- test/data/repository/tasks_repo_impl_test.mocks.dart
- test/data/repository/users_repo_impl_test.mocks.dart
- test/presentation/providers/user_provider_test.mocks.dart
- test/presentation/views/home_screen_test.mocks.dart

✅ Si los archivos se generan → Continúa
❌ Si hay errores → Revisa los errores en la consola

### Paso 3: Ejecutar Tests Unitarios

```bash
flutter test
```

**Resultado esperado**:
```
00:00 +1: test/domain/models/task_model_test.dart: ...
00:00 +2: test/domain/models/task_model_test.dart: ...
...
00:20 +66: All tests passed!
```

✅ Si ves "All tests passed!" → ¡Éxito!
❌ Si hay fallos → Ver sección "Solución de Problemas"

## 🎯 Verificación por Componente

### Models (12 tests)
```bash
flutter test test/domain/models/
```
**Esperado**: ✅ All 12 tests passed!

### Entities (11 tests)
```bash
flutter test test/data/entities/
```
**Esperado**: ✅ All 11 tests passed!

### Use Cases (15 tests)
```bash
flutter test test/domain/usecases/
```
**Esperado**: ✅ All 15 tests passed!

### Repositories (10 tests)
```bash
flutter test test/data/repository/
```
**Esperado**: ✅ All 10 tests passed!

### Providers (11 tests)
```bash
flutter test test/presentation/providers/
```
**Esperado**: ✅ All 11 tests passed!

### Widgets (8 tests)
```bash
flutter test test/presentation/views/
```
**Esperado**: ✅ All 8 tests passed!

## 📊 Verificación de Cobertura

```bash
flutter test --coverage
```

**Resultado esperado**:
```
00:20 +66: All tests passed!
```

**Verificar archivo de cobertura**:
```bash
ls -la coverage/lcov.info
```

✅ Si existe el archivo → Cobertura generada correctamente
❌ Si no existe → Ejecuta de nuevo el comando

**Ver cobertura (si tienes lcov instalado)**:
```bash
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html  # macOS
```

## 🔍 Tests de Integración

### Verificar que existe el archivo
```bash
ls -la integration_test/app_test.dart
```

### Ejecutar (requiere emulador/dispositivo)
```bash
# Verificar dispositivos
flutter devices

# Si hay un dispositivo/emulador disponible:
flutter test integration_test/app_test.dart
```

**Resultado esperado**:
```
00:00 +1: Flujo completo de la aplicación Flujo de registro, login y gestión de tareas
...
02:30 +5: All tests passed!
```

## 🐛 Solución de Problemas

### Error: "Missing stub" o "Mock not found"

**Problema**: No se generaron los mocks
**Solución**:
```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Error: "Cannot find package"

**Problema**: Dependencias no instaladas
**Solución**:
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Error: "Bad state: No test"

**Problema**: Estructura incorrecta del test
**Solución**: Verifica que tus tests estén dentro de bloques `test()` o `testWidgets()`

### Error en Tests de Integración

**Problema**: No hay dispositivo/emulador
**Solución**:
```bash
# Ver emuladores disponibles
flutter emulators

# Iniciar un emulador
flutter emulators --launch <emulator_id>

# O abrir simulador (macOS)
open -a Simulator
```

### Tests muy lentos

**Problema**: Primera ejecución o muchos tests
**Solución**: La primera ejecución es más lenta. Las siguientes serán más rápidas.

### Error de permisos en scripts

**Problema**: Scripts no son ejecutables
**Solución**:
```bash
chmod +x run_tests.sh
chmod +x run_integration_tests.sh
```

## ✨ Verificación Final

Ejecuta esta secuencia completa:

```bash
# 1. Limpiar todo
flutter clean

# 2. Obtener dependencias
flutter pub get

# 3. Generar mocks
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Ejecutar tests
flutter test

# 5. Generar cobertura
flutter test --coverage
```

### ✅ Todo está correcto si:
- [x] Las dependencias se instalan sin errores
- [x] Los mocks se generan correctamente
- [x] Todos los 66 tests unitarios pasan
- [x] Se genera el archivo de cobertura
- [x] No hay warnings críticos

### ❌ Hay problemas si:
- [ ] Hay errores al instalar dependencias
- [ ] Los mocks no se generan
- [ ] Los tests fallan
- [ ] No se genera el archivo de cobertura

## 📈 Métricas Esperadas

```
Total de Tests: 71
├─ Unitarios: 66
│  ├─ Models: 12 ✓
│  ├─ Entities: 11 ✓
│  ├─ Use Cases: 15 ✓
│  ├─ Repositories: 10 ✓
│  ├─ Providers: 11 ✓
│  └─ Widgets: 8 ✓
└─ Integración: 5

Tiempo de Ejecución:
├─ Tests Unitarios: ~20 segundos
└─ Tests Integración: ~2-5 minutos

Cobertura: ~85%
```

## 🎉 Confirmación de Éxito

Si todos los pasos anteriores funcionaron, deberías poder:

1. ✅ Ejecutar `flutter test` sin errores
2. ✅ Ver "All 66 tests passed!"
3. ✅ Generar reporte de cobertura
4. ✅ Ejecutar tests de integración (con dispositivo)
5. ✅ Ver los archivos `.mocks.dart` generados

## 🚀 Próximos Pasos

Una vez verificado todo:

1. **Ejecuta tests regularmente** durante el desarrollo
2. **Mantén la cobertura alta** (>80%)
3. **Agrega tests** para nuevas funcionalidades
4. **Configura CI/CD** con el workflow incluido
5. **Revisa la documentación** cuando necesites más información

## 📚 Documentación de Referencia

- **Inicio Rápido**: QUICK_START_TESTING.md
- **Guía Completa**: TEST_README.md
- **Resumen Detallado**: TESTING_SUMMARY.md
- **Resumen Ejecutivo**: RESUMEN_TESTS.md
- **Diagramas**: tests_diagram.md

---

**Última actualización**: Noviembre 2025
**Versión**: 1.0.0

**Estado del Proyecto**: ✅ Tests completamente implementados y funcionando

