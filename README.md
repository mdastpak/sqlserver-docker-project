# SQL Server Docker Project

A Docker Compose setup for Microsoft SQL Server with Adminer web-based SQL management interface.

## Prerequisites

- Docker
- Docker Compose

## Quick Start

1. Clone this repository
2. Run the containers:
   ```bash
   docker-compose up -d
   ```

## Services

### SQL Server
- **Image**: Microsoft SQL Server 2022 Latest
- **Port**: 1433
- **SA Password**: YourStrong@Passw0rd
- **Database**: master (default)

### Adminer (SQL Management)
- **Port**: 8080
- **URL**: http://localhost:8080
- **Login Details**:
  - System: Microsoft SQL Server
  - Server: sqlserver
  - Username: sa
  - Password: YourStrong@Passw0rd

## Usage

1. Start services:
   ```bash
   docker-compose up -d
   ```

2. Access Adminer at http://localhost:8080

3. Connect to SQL Server using the credentials above

4. Stop services:
   ```bash
   docker-compose down
   ```

## Security Notes

- Change the default SA password in production
- Consider using environment variables for sensitive data
- The current setup is intended for development purposes

## Data Persistence

SQL Server data is persisted in a Docker volume named `sqlserver_data`.