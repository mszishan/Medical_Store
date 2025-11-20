@echo off
echo Starting Medical Store SQLite Database Setup...

set DB_DIR=web\WEB-INF\db
set DB_FILE=%DB_DIR%\medical_store.db
set SQL_SCHEMA=web\WEB-INF\sql\sqlite_schema.sql
set SQLITE_PATH=sqlite3.exe

REM Create directory if it doesn't exist
if not exist %DB_DIR% mkdir %DB_DIR%

REM Check if the SQL schema file exists
if not exist %SQL_SCHEMA% (
    echo SQL schema file not found: %SQL_SCHEMA%
    exit /b 1
)

REM Create or overwrite the SQLite database and import the schema
echo Creating SQLite database and importing schema...
if exist %DB_FILE% del %DB_FILE%
%SQLITE_PATH% %DB_FILE% < %SQL_SCHEMA%

if %ERRORLEVEL% == 0 (
    echo SQLite database setup completed successfully!
    echo You can now deploy and run the application.
) else (
    echo Database setup failed. Please make sure sqlite3.exe is in your PATH or in the current directory.
)

pause 