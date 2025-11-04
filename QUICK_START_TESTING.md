# 🚀 Inicio Rápido - Testing

Guía rápida para comenzar a ejecutar los tests en este proyecto.

## ⚡ TL;DR (Demasiado Largo; No Leí)

```bash
# Opción 1: Usando el script automatizado
./run_tests.sh

# Opción 2: Usando Make
make setup     # Solo la primera vez
make test      # Ejecutar tests

# Opción 3: Comandos manuales
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter test
```

## 📋 Pasos Detallados

### 1️⃣ Primera Vez (Configuración)

```bash
# Instalar dependencias
flutter pub get

# Generar los mocks necesarios
flutter pub run build_runner build --delete-conflicting-outputs
```

**⏱️ Tiempo estimado**: 2-3 minutos

### 2️⃣ Ejecutar Tests Unitarios

```bash
# Ejecutar todos los tests
flutter test

# Ejecutar tests con output detallado
flutter test --reporter expanded

# Ejecutar un test específico
flutter test test/domain/models/task_model_test.dart
```

**⏱️ Tiempo estimado**: 10-20 segundos

### 3️⃣ Ver Cobertura de Tests

```bash
# Generar reporte de cobertura
flutter test --coverage

# Si tienes lcov instalado (brew install lcov en macOS):
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

**⏱️ Tiempo estimado**: 30 segundos

### 4️⃣ Ejecutar Tests de Integración

```bash
# 1. Inicia un emulador o conecta un dispositivo físico
flutter devices

# 2. Ejecuta los tests de integración
flutter test integration_test/app_test.dart
```

**⏱️ Tiempo estimado**: 2-5 minutos

## 🛠️ Usando los Scripts Incluidos

### Script Principal de Tests

```bash
chmod +x run_tests.sh  # Solo la primera vez
./run_tests.sh
```

Este script:
✅ Instala dependencias
✅ Genera mocks
✅ Ejecuta tests unitarios
✅ Genera reporte de cobertura

### Script de Tests de Integración

```bash
chmod +x run_integration_tests.sh  # Solo la primera vez
./run_integration_tests.sh
```

## 🎯 Usando Makefile

Si prefieres usar Make (más corto):

```bash
make setup          # Configuración inicial
make test           # Tests unitarios
make test-coverage  # Tests con cobertura
make test-integration  # Tests de integración
make test-all       # Todos los tests
make pre-commit     # Verificación antes de commit
```

## 📊 Resultados Esperados

### ✅ Tests Exitosos

```
00:00 +1: test/domain/models/task_model_test.dart: TaskModel debe crear un TaskModel correctamente
00:00 +2: test/domain/models/task_model_test.dart: TaskModel debe crear un TaskModel desde TaskEntity
...
00:05 +60: All tests passed!
```

### ❌ Si hay Errores

**Error: "Missing stub" o "MockClass not found"**
```bash
# Solución: Regenerar mocks
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

**Error: "Cannot find package"**
```bash
# Solución: Reinstalar dependencias
flutter clean
flutter pub get
```

## 📈 Estructura de Tests

```
test/
├── data/               # Tests de capa de datos
│   ├── entities/      # Tests de entities (11 tests)
│   └── repository/    # Tests de repositorios (9 tests)
├── domain/            # Tests de lógica de negocio
│   ├── models/        # Tests de modelos (12 tests)
│   └── usecases/      # Tests de casos de uso (15 tests)
└── presentation/      # Tests de UI
    ├── providers/     # Tests de providers (11 tests)
    └── views/         # Tests de widgets (8 tests)

integration_test/
└── app_test.dart      # Tests end-to-end (5 tests)

Total: ~71 tests
```

## 🎓 Ejemplos de Comandos Útiles

```bash
# Ejecutar tests de una carpeta específica
flutter test test/domain/

# Ejecutar tests que coincidan con un patrón
flutter test --name "should create"

# Ejecutar tests en modo watch (re-ejecuta automáticamente)
flutter test --watch

# Ejecutar tests con más información de debugging
flutter test --verbose

# Ejecutar solo un grupo de tests
flutter test test/domain/usecases/

# Ver lista de dispositivos disponibles
flutter devices

# Ejecutar tests en un dispositivo específico
flutter test integration_test/ -d <device_id>
```

## 🐛 Solución de Problemas Comunes

### 1. Los tests no encuentran los mocks

**Problema**: `Error: Cannot find MockClassName`

**Solución**:
```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2. Error de dependencias

**Problema**: `Error: Could not resolve package`

**Solución**:
```bash
flutter clean
rm pubspec.lock
flutter pub get
```

### 3. Tests de integración no funcionan

**Problema**: No se puede conectar con el dispositivo

**Solución**:
```bash
# Verificar dispositivos
flutter devices

# Si no hay dispositivos, inicia un emulador
flutter emulators
flutter emulators --launch <emulator_id>

# O usa un emulador ya en ejecución
open -a Simulator  # macOS
```

### 4. Timeout en tests de integración

**Problema**: Tests se cuelgan o tardan mucho

**Solución**:
- Asegúrate de que el dispositivo/emulador tiene suficientes recursos
- Cierra otras apps que consuman recursos
- Considera ejecutar los tests uno por uno:
  ```bash
  flutter test integration_test/app_test.dart --name "Flujo de registro"
  ```

## 📚 Recursos Adicionales

- **Documentación completa**: Ver `TEST_README.md`
- **Resumen de tests**: Ver `TESTING_SUMMARY.md`
- **Scripts automatizados**: `run_tests.sh` y `run_integration_tests.sh`
- **Comandos Make**: Ver `Makefile`

## ✨ Tips Pro

1. **Ejecuta tests antes de cada commit**
   ```bash
   make pre-commit
   ```

2. **Mantén los mocks actualizados**
   ```bash
   # Cada vez que cambies una interfaz o agregues nuevos mocks
   flutter pub run build_runner watch
   ```

3. **Usa aliases para comandos comunes**
   ```bash
   # Agrega a tu .zshrc o .bashrc:
   alias ftest='flutter test'
   alias ftestc='flutter test --coverage'
   alias fbuild='flutter pub run build_runner build --delete-conflicting-outputs'
   ```

4. **Configura tu IDE**
   - VS Code: Instala la extensión "Flutter"
   - Android Studio: Usa "Run > Run with Coverage"

## 🎉 ¡Listo!

Ahora estás listo para ejecutar los tests. ¡Buena suerte! 🚀

Si encuentras problemas, revisa:
1. `TEST_README.md` para documentación completa
2. `TESTING_SUMMARY.md` para ver todos los tests disponibles
3. Los comentarios en los archivos de test para ejemplos específicos

