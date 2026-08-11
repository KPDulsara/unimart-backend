# UniMart Backend

This repository contains the backend service for UniMart, built using Spring Boot, Java 21, Maven, Flyway, and MySQL.

## Prerequisites
- **Java Development Kit (JDK) 21**
- **Maven 3.8+** or standard Maven Wrapper
- **MySQL Database Server**

## Getting Started

### 1. Configure Environment Variables
Copy `.env.example` to `.env` and adjust the values according to your local configuration:
```bash
cp .env.example .env
```

Define the system environment variables or set them in your IDE configurations:
- `SPRING_DATASOURCE_URL`: JDBC database URL (e.g. `jdbc:mysql://localhost:3306/unimart_db`)
- `SPRING_DATASOURCE_USERNAME`: MySQL user (e.g. `root`)
- `SPRING_DATASOURCE_PASSWORD`: MySQL password

### 2. Run the Application
You can run the application using Maven:
```bash
mvn spring-boot:run
```

The server will start on port `8080` (by default) or the custom port defined via the `PORT` environment variable.

## Features & Endpoints

### 1. Health Checks
- **Health Info (Actuator):** [http://localhost:8080/actuator/health](http://localhost:8080/actuator/health)
- **Ping/Health Controller:** [http://localhost:8080/api/v1/ping](http://localhost:8080/api/v1/ping) or `/api/v1/health`

### 2. Database Migrations
Database schema migrations are automatically managed by Flyway. Migration scripts are located in `src/main/resources/db/migration/`.

- On application startup, Flyway will run any pending migrations.
- Hibernate schema auto-generation is set to `validate` to ensure it aligns with migrations without making implicit changes.
