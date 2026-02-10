# OmniShop - Sistema de E-Commerce Full Stack

Este proyecto es una plataforma de comercio electrónico diseñada para servir como práctica integral de desarrollo Full Stack, integrando múltiples tecnologías y arquitecturas.

## Estructura del Proyecto

El proyecto está organizado como un monorepo con la siguiente estructura:

- **/backend-core**: API principal en **Java Spring Boot**. Maneja usuarios, autenticación y órdenes.
- **/backend-catalog**: API de catálogo en **PHP Laravel**. Maneja productos y categorías.
- **/frontend-admin**: Panel de administración en **Angular**.
- **/frontend-store**: Tienda pública en **Astro**.
- **/data**: Scripts SQL y datos semilla para **MySQL/MariaDB**.
- **/scripts**: Scripts de utilidad para automatización (Bash/Python/PowerShell).
- **/docs**: Documentación adicional del proyecto.

## Requisitos Previos

Asegúrate de tener instaladas las siguientes herramientas:

- Java JDK 17+
- PHP 8.1+ & Composer
- Node.js 18+ & NPM
- Python 3.9+
- MySQL / MariaDB
- Git

## Primeros Pasos

1.  Revisa los scripts en `/scripts` para inicializar el entorno.
2.  Configura la base de datos ejecutando los scripts en `/data`.
