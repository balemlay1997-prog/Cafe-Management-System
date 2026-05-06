# Cafe Management System - JavaFX

This project is a desktop cafe management system built with JavaFX and designed to satisfy the requested project criteria.

## Included Features

- Attractive and consistent JavaFX UI with shared styling in `resources/styles/app.css`
- Login and logout workflow
- Password hashing using `PBKDF2WithHmacSHA256`
- Dashboard with summary cards, chart, and recent orders
- Master-detail inventory screen
- CRUD for products, orders, and users
- Data grid behaviors: sorting, filtering, pagination, page-size selection, and updating
- Report export to PDF and Excel-compatible `.xls`
- XML file persistence

## Demo Accounts

- `admin` / `admin123`
- `cashier` / `cashier123`

## Project Structure

- `src/com/cafes/app` application entry point
- `src/com/cafes/model` domain models
- `src/com/cafes/service` authentication, persistence, security, and reports
- `src/com/cafes/ui` JavaFX screens
- `resources/styles/app.css` shared UI theme
- `data/cafes-data.xml` XML data source
- `dist/` generated report exports

## Requirements

- Java 17+ or newer
- JavaFX SDK installed locally

## Run
1. Set your JavaFX SDK lib path:
   PowerShell: `$env:JAVA_FX_LIB='C:\path\to\javafx-sdk\lib'`
2. Compile:
   `./build.ps1`
3. Run:
   `./run.ps1`

## Maven

- Build: `mvn clean package`
- Run: `mvn javafx:run`

## Notes

- Because this environment does not include Maven/Gradle or a bundled JavaFX SDK, the build scripts use `javac` and `java` directly.
- A `pom.xml` is included so the project can also be opened as a Maven project in IDEs.
- Reports are exported into the `dist` folder.
- Seed data is created automatically on first launch.
