# SQL Server Docker Project

A Docker Compose setup for Microsoft SQL Server with Adminer web-based SQL management interface, featuring automatic AdventureWorks2022 database restoration and environment variable configuration.

## Features

- **SQL Server 2022 Express Edition** with persistent data storage
- **Adminer web interface** for database management
- **Automatic AdventureWorks2022 database restoration** on first startup
- **Environment variable configuration** for easy customization
- **Docker volume persistence** for data safety

## Prerequisites

- Docker
- Docker Compose

## Quick Start

1. Clone this repository
2. (Optional) Customize environment variables in `.env` file
3. Run the containers:
   ```bash
   docker-compose up -d
   ```

## Configuration

### Environment Variables

The setup uses environment variables with sensible defaults. You can customize them by editing the `.env` file:

```env
# SQL Server Configuration
SA_PASSWORD=YourStrong@Passw0rd
SQL_PORT=1433

# Adminer Configuration
ADMINER_PORT=8080
```

## Services

### SQL Server
- **Image**: Microsoft SQL Server 2022 Latest
- **Port**: 1433 (configurable via `SQL_PORT`)
- **SA Password**: Configurable via `SA_PASSWORD` environment variable
- **Databases**: 
  - master (default)
  - AdventureWorks2022 (automatically restored from backup)

### Adminer (SQL Management)
- **Port**: 8080 (configurable via `ADMINER_PORT`)
- **URL**: http://localhost:8080
- **Login Details**:
  - System: Microsoft SQL Server
  - Server: sqlserver
  - Username: sa
  - Password: [Your SA_PASSWORD from .env file]

## AdventureWorks2022 Database

The setup automatically restores the AdventureWorks2022 sample database on first startup:

- **Backup Location**: `./backup/AdventureWorks2022.bak`
- **Restoration**: Automatic on container startup
- **Script Location**: `./scripts/restore-adventureworks.sql`

### Manual Database Restoration

If you need to restore the database manually:

```bash
docker exec -it sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'YourStrong@Passw0rd' -C -i /scripts/restore-adventureworks.sql
```

## Usage

1. **Start services**:
   ```bash
   docker-compose up -d
   ```

2. **Monitor startup** (to see database restoration):
   ```bash
   docker-compose logs -f sqlserver
   ```

3. **Access Adminer** at http://localhost:8080

4. **Connect to SQL Server** using your configured credentials

5. **Stop services**:
   ```bash
   docker-compose down
   ```

## Directory Structure

```
.
├── backup/                     # Database backup files
│   └── AdventureWorks2022.bak
├── scripts/                    # Database scripts
│   ├── restore-adventureworks.sh
│   └── restore-adventureworks.sql
├── .env                       # Environment configuration
├── docker-compose.yml         # Docker Compose configuration
└── README.md
```

## Security Notes

- Change the default SA password in production environments
- The current setup is intended for development purposes
- Database backups contain sample data only
- Consider using Docker secrets for production deployments

## Data Persistence

- **SQL Server data**: Persisted in Docker volume `sqlserver_data`
- **Database backups**: Stored in `./backup/` directory
- **Custom scripts**: Available in `./scripts/` directory

## Troubleshooting

### Database Restoration Issues
- Check container logs: `docker-compose logs sqlserver`
- Verify backup file exists: `ls -la backup/`
- Ensure SQL Server is fully started before restoration attempts

### Connection Issues
- Verify ports are not in use: `netstat -an | grep :1433`
- Check firewall settings
- Confirm SA password matches your `.env` configuration