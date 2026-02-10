# init-project.ps1
# Script para inicializar la estructura del proyecto OmniShop en Windows

Write-Host "Inicializando estructura del proyecto OmniShop..." -ForegroundColor Green

# Definir directorios
$directories = @(
    "backend-core",
    "backend-catalog",
    "frontend-admin",
    "frontend-store",
    "data",
    "scripts",
    "docs"
)

# Crear directorios
foreach ($dir in $directories) {
    if (-not (Test-Path -Path $dir)) {
        New-Item -ItemType Directory -Path $dir | Out-Null
        Write-Host "Created directory: $dir"
    }
    else {
        Write-Host "Directory already exists: $dir" -ForegroundColor Yellow
    }
}

# Crear archivos base si no existen
if (-not (Test-Path "README.md")) {
    Set-Content -Path "README.md" -Value "# OmniShop Project"
    Write-Host "Created README.md"
}

if (-not (Test-Path ".gitignore")) {
    Set-Content -Path ".gitignore" -Value "node_modules/`ntarget/`nvendor/"
    Write-Host "Created .gitignore"
}

Write-Host "Inicialización completa." -ForegroundColor Green
