# Data Integrity Blockchain - Setup Guide

## Prerequisites
- JDK 8 or higher
- Apache Tomcat 9.0 or higher
- MySQL 5.7 or higher
- Eclipse IDE (recommended) or IntelliJ

---

## Step 1: Set Up MySQL Database

1. Open MySQL Workbench or command line
2. Run the database schema script:
   ```
   Database_Schema.sql
   ```
   
   Or execute these commands:
   ```sql
   CREATE DATABASE IF NOT EXISTS mjbc01_2025;
   USE mjbc01_2025;
   
   -- Then run the CREATE TABLE statements from Database_Schema.sql
   ```

---

## Step 2: Import Project to IDE

### Eclipse:
1. File → Import → General → Existing Projects into Workspace
2. Browse to the project folder
3. Click Finish

### IntelliJ:
1. File → Open → Select project folder
2. Configure as Web Application

---

## Step 3: Configure Server

### Eclipse:
1. Window → Preferences → Server → Runtime Environments
2. Add Apache Tomcat 9.0
3. Right-click project → Properties → Project Facets
4. Check "Dynamic Web Module" and "Java"

---

## Step 4: Deploy and Run

### Option A: Eclipse
1. Right-click project → Run As → Run on Server
2. Select Tomcat server
3. Click Finish

### Option B: Manual
1. Export project as WAR file
2. Copy to Tomcat webapps folder
3. Start Tomcat

---

## Step 5: Access Application

Open browser and go to:
```
http://localhost:8080/
```

---

## Login Credentials

| Role | Email | Password |
|------|-------|----------|
| Admin | cloud | cloud |
| Owner | Register new account | - |
| User | Register new account | - |

---

## Project Structure

```
MINIPROJECT/
├── src/
│   └── com/
│       ├── servlets/    (18 files)
│       ├── dao/         (12 files)
│       ├── bean/        (1 file)
│       └── utils/       (4 files)
├── WebContent/
│   ├── *.jsp           (UI pages)
│   ├── WEB-INF/
│   │   └── web.xml
│   └── css/, js/, img/
├── build/              (compiled classes)
└── Database_Schema.sql (database setup)
```

---

## Features

- ✅ File Upload with AES-256 Encryption
- ✅ Blockchain-based Integrity Verification
- ✅ Proof-of-Work Mining
- ✅ OTP Verification
- ✅ Role-based Access Control
- ✅ Activity Logging

---

## Troubleshooting

### Database Connection Error
- Check MySQL is running
- Verify username/password in DBConnection.java

### ClassNotFoundException
- Add MySQL connector JAR to build path
- Location: mysql-connector-java-5.x.x.jar

### 404 Error
- Ensure Tomcat is running
- Check project is deployed to webapps

---

## Default Configuration

- Database: mjbc01_2025
- Username: root
- Password: root
- Port: 3306
- Web App: http://localhost:8080/