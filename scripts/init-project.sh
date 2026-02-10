#!/bin/bash
# init-project.sh
# Script para inicializar la estructura del proyecto OmniShop

echo "Inicializando estructura del proyecto OmniShop..."

# Definir directorios
directories=(
    "backend-core"
    "backend-catalog"
    "frontend-admin"
    "frontend-store"
    "data"
    "scripts"
    "docs"
)

# Crear directorios
for dir in "${directories[@]}"; do
    if [ ! -d "$dir" ]; then
        mkdir -p "$dir"
        echo "Created directory: $dir"
    else
        echo "Directory already exists: $dir"
    fi
done

# Crear archivos base si no existen
if [ ! -f "README.md" ]; then
    echo "# OmniShop Project" > README.md
    echo "Created README.md"
fi

if [ ! -f ".gitignore" ]; then
    echo -e "node_modules/\ntarget/\nvendor/" > .gitignore
    echo "Created .gitignore"
fi

echo "Inicialización completa."
