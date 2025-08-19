#!/bin/bash

# Wait for SQL Server to be ready
echo "Waiting for SQL Server to start..."
sleep 45

# Use built-in sqlcmd from SQL Server installation
echo "Running database restore script..."
/opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$SA_PASSWORD" -C -i /scripts/restore-adventureworks.sql

if [ $? -eq 0 ]; then
    echo "Database restore script completed successfully!"
else
    echo "Database restore script failed."
fi