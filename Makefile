# Makefile para Todo Riverpod
# Facilita la ejecución de comandos comunes

.PHONY: help install build-runner test test-coverage test-integration clean format lint run

# Comando por defecto: mostrar ayuda
help:
	@echo "Comandos disponibles:"
	@echo "  make install          - Instalar dependencias"
	@echo "  make build-runner     - Generar mocks y código"
	@echo "  make test             - Ejecutar tests unitarios"
	@echo "  make test-coverage    - Ejecutar tests con cobertura"
	@echo "  make test-integration - Ejecutar tests de integración"
	@echo "  make clean            - Limpiar archivos generados"
	@echo "  make format           - Formatear código"
	@echo "  make lint             - Analizar código"
	@echo "  make run              - Ejecutar la aplicación"

# Instalar dependencias
install:
	@echo "📦 Instalando dependencias..."
	flutter pub get

# Generar código con build_runner
build-runner:
	@echo "🔨 Generando mocks y código..."
	flutter pub run build_runner build --delete-conflicting-outputs

# Ejecutar tests unitarios
test:
	@echo "🧪 Ejecutando tests unitarios..."
	flutter test

# Ejecutar tests con cobertura
test-coverage:
	@echo "📊 Ejecutando tests con cobertura..."
	flutter test --coverage
	@echo "✅ Reporte generado en: coverage/lcov.info"
	@if command -v genhtml >/dev/null 2>&1; then \
		echo "🌐 Generando reporte HTML..."; \
		genhtml coverage/lcov.info -o coverage/html --quiet; \
		echo "✅ Reporte HTML generado en: coverage/html/index.html"; \
		open coverage/html/index.html 2>/dev/null || xdg-open coverage/html/index.html 2>/dev/null || true; \
	else \
		echo "⚠️  Instala 'lcov' para generar reportes HTML: brew install lcov (macOS)"; \
	fi

# Ejecutar tests de integración
test-integration:
	@echo "🧪 Ejecutando tests de integración..."
	@echo "⚠️  Asegúrate de tener un dispositivo/emulador ejecutándose"
	flutter test integration_test/

# Limpiar archivos generados
clean:
	@echo "🧹 Limpiando archivos generados..."
	flutter clean
	flutter pub get

# Formatear código
format:
	@echo "💅 Formateando código..."
	dart format lib test integration_test

# Analizar código
lint:
	@echo "🔍 Analizando código..."
	flutter analyze

# Ejecutar la aplicación
run:
	@echo "🚀 Ejecutando aplicación..."
	flutter run

# Configuración completa (instalar + generar mocks)
setup: install build-runner
	@echo "✅ Configuración completa"

# Ejecutar todos los tests (unitarios + integración)
test-all: test test-integration
	@echo "✅ Todos los tests completados"

# Verificación antes de commit (format + lint + test)
pre-commit: format lint test
	@echo "✅ Código listo para commit"

