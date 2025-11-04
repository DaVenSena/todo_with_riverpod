#!/bin/bash

echo "🧪 Script de Tests de Integración - Todo Riverpod"
echo "=================================================="
echo ""

# Colores para output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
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

# Función para mostrar info
show_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# Verificar dispositivos disponibles
show_step "Verificando dispositivos disponibles..."
devices=$(flutter devices)
echo "$devices"
echo ""

# Preguntar si continuar
read -p "¿Deseas ejecutar los tests de integración? (y/n): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    show_info "Tests de integración cancelados"
    exit 0
fi

# Ejecutar tests de integración
show_step "Ejecutando tests de integración..."
show_info "Esto puede tomar varios minutos..."
echo ""

if flutter test integration_test/app_test.dart; then
    show_success "Tests de integración pasaron correctamente"
else
    show_error "Algunos tests de integración fallaron"
    exit 1
fi

echo ""
echo "======================================"
echo -e "${GREEN}🎉 Tests de integración completados!${NC}"
echo "======================================"

