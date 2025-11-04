#!/bin/bash

echo "🧪 Script de Testing para Todo Riverpod"
echo "======================================"
echo ""

# Colores para output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Función para mostrar paso actual
show_step() {
    echo -e "${YELLOW}➡️  $1${NC}"
}

# Función para mostrar éxito
show_success() {
    echo -e "${GREEN}✅ $1${NC}"
    echo ""
}

# Función para mostrar error
show_error() {
    echo -e "${RED}❌ $1${NC}"
    echo ""
}

# Paso 1: Instalar dependencias
show_step "Instalando dependencias..."
if flutter pub get; then
    show_success "Dependencias instaladas correctamente"
else
    show_error "Error al instalar dependencias"
    exit 1
fi

# Paso 2: Generar mocks
show_step "Generando mocks con build_runner..."
if flutter pub run build_runner build --delete-conflicting-outputs; then
    show_success "Mocks generados correctamente"
else
    show_error "Error al generar mocks"
    exit 1
fi

# Paso 3: Ejecutar tests unitarios
show_step "Ejecutando tests unitarios..."
if flutter test; then
    show_success "Tests unitarios pasaron correctamente"
else
    show_error "Algunos tests unitarios fallaron"
    exit 1
fi

# Paso 4: Generar reporte de cobertura
show_step "Generando reporte de cobertura..."
if flutter test --coverage; then
    show_success "Reporte de cobertura generado"
    
    # Si genhtml está disponible, generar HTML
    if command -v genhtml &> /dev/null; then
        show_step "Generando reporte HTML de cobertura..."
        genhtml coverage/lcov.info -o coverage/html --quiet
        show_success "Reporte HTML generado en coverage/html/index.html"
    else
        echo "ℹ️  Instala 'lcov' para generar reportes HTML: brew install lcov (macOS)"
    fi
else
    show_error "Error al generar cobertura"
fi

echo ""
echo "======================================"
echo -e "${GREEN}🎉 Todos los tests completados exitosamente!${NC}"
echo "======================================"

