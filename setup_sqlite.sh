#!/bin/bash

# Variables
DB_DIR="web/WEB-INF/db"
DB_FILE="$DB_DIR/medical_store.db"
SQL_SCHEMA="web/WEB-INF/sql/sqlite_schema.sql"

echo "Starting Medical Store SQLite Database Setup..."

mkdir -p "$DB_DIR"

if [ ! -f "$SQL_SCHEMA" ]; then
    echo "SQL schema file not found: $SQL_SCHEMA"
    exit 1
fi

# Create or overwrite the SQLite database and import the schema

echo "Creating SQLite database and importing schema..."
rm -f "$DB_FILE"
sqlite3 "$DB_FILE" < "$SQL_SCHEMA"

# Insert admin user
sqlite3 "$DB_FILE" "INSERT INTO users (username, password, email, full_name, role) VALUES ('admin', 'admin123', 'admin@medicalstore.com', 'Administrator', 'admin')"

if [ $? -eq 0 ]; then
    echo "SQLite database setup completed successfully!"
    echo "You can now deploy and run the application."
else
    echo "Database setup failed. Please check if sqlite3 is installed and try again."
fi 