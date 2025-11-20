# Medical Store Web Application

This is an online medical store web application built with JSP, Java, and SQLite.

## Setup Instructions

### Prerequisites
- JDK 8 or higher
- A Java servlet container (Apache Tomcat)
- SQLite3 (for database setup)

### Database Setup

#### Option 1: Automated Setup
1. Run the appropriate script for your operating system:
   - **Windows**: Double-click `setup_sqlite.bat`
   - **macOS/Linux**: Open Terminal, navigate to project directory and run `./setup_sqlite.sh`

#### Option 2: Manual Setup
1. Create the directory `web/WEB-INF/db` if it doesn't exist
2. Run SQLite using the schema file:
   ```
   sqlite3 web/WEB-INF/db/medical_store.db < web/WEB-INF/sql/sqlite_schema.sql
   ```

### Application Deployment
1. Deploy the application to Tomcat:
   - Copy the entire project to your Tomcat webapps folder
   - Alternatively, create a WAR file and deploy it through the Tomcat manager
2. Access the application at http://localhost:8080/MedicalStore/

### Advantages of SQLite
- No server configuration needed
- Self-contained database file
- Zero configuration
- Cross-platform compatibility
- Lightweight with minimal resource usage

## Default Admin Credentials
- Username: admin
- Password: admin123

## Features
- User registration and login
- Product browsing and search
- Shopping cart functionality
- Checkout process
- Admin panel for product management 