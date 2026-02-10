# OmniShop Initialization Script (PowerShell)
# Usage: ./init-project.ps1

Write-Host "Initializing OmniShop Project Structure..."

# Create core directories
New-Item -ItemType Directory -Force -Path backend-core
New-Item -ItemType Directory -Force -Path backend-catalog
New-Item -ItemType Directory -Force -Path frontend-admin
New-Item -ItemType Directory -Force -Path frontend-store
New-Item -ItemType Directory -Force -Path data
New-Item -ItemType Directory -Force -Path scripts
New-Item -ItemType Directory -Force -Path docs

# Create placeholder READMEs for each service
Set-Content -Path backend-core/README.md -Value "# Backend Core (Java Spring Boot)"
Set-Content -Path backend-catalog/README.md -Value "# Backend Catalog (PHP Laravel)"
Set-Content -Path frontend-admin/README.md -Value "# Frontend Admin (Angular)"
Set-Content -Path frontend-store/README.md -Value "# Frontend Store (Astro)"
Set-Content -Path data/README.md -Value "# Database & Data Scripts"
Set-Content -Path scripts/README.md -Value "# Automation Scripts"
Set-Content -Path docs/README.md -Value "# Documentation"

Write-Host "Project structure created successfully."
