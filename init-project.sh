#!/bin/bash

# OmniShop Initialization Script
# Usage: ./init-project.sh

echo "Initializing OmniShop Project Structure..."

# Create core directories
mkdir -p backend-core
mkdir -p backend-catalog
mkdir -p frontend-admin
mkdir -p frontend-store
mkdir -p data
mkdir -p scripts
mkdir -p docs

# Create placeholder READMEs for each service
echo "# Backend Core (Java Spring Boot)" > backend-core/README.md
echo "# Backend Catalog (PHP Laravel)" > backend-catalog/README.md
echo "# Frontend Admin (Angular)" > frontend-admin/README.md
echo "# Frontend Store (Astro)" > frontend-store/README.md
echo "# Database & Data Scripts" > data/README.md
echo "# Automation Scripts" > scripts/README.md
echo "# Documentation" > docs/README.md

echo "Project structure created successfully."
