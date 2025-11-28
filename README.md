00:05 +2: All tests passed!# Gestor de Gastos - Clean Architecture & Repository Pattern

Este proyecto es una aplicación móvil desarrollada en Flutter siguiendo estrictamente los principios de **Clean Architecture** (Arquitectura Limpia) y el **Patrón Repository**.

##  Objetivo
Permitir al usuario registrar y controlar sus gastos personales, manteniendo una persistencia de datos local y una separación clara de responsabilidades en el código.

## [cite_start] Arquitectura (Clean Architecture) [cite: 19]

El proyecto está modularizado en 3 capas independientes para asegurar bajo acoplamiento y alta mantenibilidad:

1.  **Domain (Dominio):** * Es el núcleo de la app. Contiene las **Entidades** (`Gasto`) y la lógica de negocio pura mediante **Casos de Uso** (`AddGastoUseCase`, `GetGastosUseCase`).
    * Define las interfaces (contratos) en `Repositories`, cumpliendo el principio de Inversión de Dependencias.
    * *No depende de ninguna librería externa ni de Flutter.*

2.  **Data (Datos):**
    * Implementa la interfaz del repositorio (`GastoRepositoryImpl`).
    * Maneja la fuente de datos externa. En este caso, usamos **Hive** (NoSQL local) para persistencia rápida y eficiente.
    * Utiliza **Modelos** (`GastoModel`) para transformar los datos crudos a entidades de dominio.

3.  **Presentation (Presentación):**
    * Contiene la UI (Screens) y el manejo de estado.
    * Usa **Provider** (`GastoProvider`) para conectar la vista con los casos de uso, manteniendo la UI reactiva y limpia de lógica.

## [cite_start] Patrones de Diseño Utilizados [cite: 28]

### [cite_start]1. Repository Pattern (Obligatorio) [cite: 29]
Se utiliza para desacoplar la lógica de negocio de la implementación de datos. 
* **Interfaz:** `domain/repositories/gasto_repository.dart`
* **Implementación:** `data/repositories/gasto_repository_impl.dart`
* **Beneficio:** Permite cambiar Hive por SQL o una API REST en el futuro sin tocar una sola línea de la lógica de negocio.

### [cite_start]2. Dependency Injection (Inyección de Dependencias) [cite: 27]
Implementado con **GetIt** (`injection_container.dart`). Permite instanciar y acceder a los Repositorios y Casos de Uso en cualquier parte de la app sin crear acoplamiento fuerte.

## [cite_start] Pruebas Unitarias [cite: 44]
Se incluyen pruebas unitarias en `test/unit_test.dart` que verifican:
1.  La correcta ejecución del caso de uso al agregar un gasto válido.
2.  La validación de reglas de negocio (ej: no permitir montos negativos).

##  Cómo ejecutar el proyecto

1.  Clonar el repositorio o descomprimir.
2.  Instalar dependencias:
    ```bash
    flutter pub get
    ```
3.  Generar adaptadores de Hive (si es necesario):
    ```bash
    dart run build_runner build
    ```
4.  Ejecutar la app:
    ```bash
    flutter run
    ```
5.  Ejecutar los tests:
    ```bash
    flutter test
    ```