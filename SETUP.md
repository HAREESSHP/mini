# Data Integrity Blockchain - Setup Guide

## Prerequisites
- JDK 8 (the project targets Java 8)
- Apache Tomcat 9
- A MongoDB Atlas cluster and database user
- VS Code with the recommended Java, Community Server Connectors, and MongoDB extensions

### Laptop compatibility notes

The development environment check found:

| Component | Detected | What to do |
|---|---|---|
| Operating system | Windows | Use the Windows VS Code and Tomcat steps below. |
| Java runtime | JDK 23.0.2 is installed; Tomcat uses it for the current MongoDB Atlas TLS connection | Its newer certificate store avoids the outdated trust roots in the laptop's Java 8u112 runtime. |
| Java compiler | JDK 8u112 is used by the deploy script with Java 8 source/target compatibility | The application still compiles to Java 8 bytecode; Tomcat runs on JDK 23. |
| Database | MongoDB Atlas is the configured target; local MySQL is not used by the app | Create an Atlas cluster/database user and configure the URI locally as `MONGODB_URI`. |
| Tomcat | Tomcat 7 was already present; Tomcat 9.0.124 is installed at `%USERPROFILE%\Tools\apache-tomcat-9.0.124` | The run task launches Tomcat with JDK 23 for current TLS certificates. The project URL is `http://localhost:8080/miniproject/`. |

You do not need to change your laptop's hardware requirements based on this check. These are software compatibility notes; RAM, disk space, and laptop model were not measured.

---

## Step 1: Set Up MongoDB Atlas

1. In MongoDB Atlas, create a cluster and a database user with a strong password.
2. Add your laptop's current IP address to the Atlas Network Access IP Access List.
3. In Atlas, copy the Java driver connection string. Replace its username/password placeholders locally; do not commit the URI or paste it into source files.
4. Copy `.env.example` to `.env` in the project root. Put your updated Atlas URI in `MONGODB_URI` and keep `MONGODB_DATABASE=miniproject`. The `.env` file is ignored by Git; do not commit it or paste the URI into chat.
5. MongoDB creates the database and collections when the application first writes data; no SQL schema script is needed. The run task loads `.env` for Tomcat.

---

## Step 2: Import Project to IDE

### Eclipse:
1. File → Import → General → Existing Projects into Workspace
2. Browse to the project folder
3. Click Finish

### VS Code:
1. Open this project folder (the folder containing `src` and `WebContent`).
2. Install the recommended Java, Community Server Connector, and MongoDB extensions.
3. Workspace settings select the installed JDK 8 for Java project builds.
4. Tomcat 9.0.124 is installed under `%USERPROFILE%\Tools\apache-tomcat-9.0.124`; the current project deployment is under its `webapps\miniproject` folder.
5. Run **Terminal → Run Task → Build, deploy, and run project on Tomcat 9**. The task prints `PROJECT LINK: http://localhost:8080/miniproject/`; open it after Tomcat reports that the server has started. Keep the task terminal open while Tomcat runs; press Ctrl+C there to stop it. Do not use plain `http://localhost/`.
6. To browse records in VS Code, open the MongoDB extension, connect using the same Atlas URI, and inspect the `miniproject` database and its collections.
7. After editing Java or web files, stop Tomcat with Ctrl+C in the task terminal, then rerun **Build, deploy, and run project on Tomcat 9**.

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

Open the application URL shown by Tomcat. For this setup, use:
```
http://localhost:8080/miniproject/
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
└── Database_Schema_MySQL_legacy.sql (unused historical schema)
```

## MongoDB collections and hashing

The application uses the `MONGODB_URI` environment variable to connect directly to Atlas. The default database name is `miniproject`; override it with `MONGODB_DATABASE`. Collections are created automatically when first written:

- `owner` and `user`: account profiles.
- `upload`: metadata, encrypted file bytes, AES key bytes, and the existing file hash.
- `blockchain`: the same mined block hashes and data segments produced by the existing Java hashing code.
- `request` and `ukeys`: access requests and shared file keys.
- `activity`: application activity records.

Hashing and proof-of-work remain in the Java code; MongoDB is only the persistence layer. The current upload limit keeps encrypted data below MongoDB's 16 MiB per-document limit.

The former MySQL schema is retained as `Database_Schema_MySQL_legacy.sql` for reference only. The app does not connect to MySQL and does not migrate any MySQL records. Leave the local MySQL service/data untouched unless you separately decide to remove it.

## VS Code troubleshooting

- If Java files are not recognized, run **Java: Configure Java Runtime** and select an installed JDK.
- If Tomcat is not listed, install Tomcat 9 and add its installation in the Servers view.
- If database actions fail, check `MONGODB_URI`, Atlas IP Access List, database-user credentials, and Tomcat's startup/console logs. Never commit the Atlas URI.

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

### Atlas connection error
- Confirm `MONGODB_URI` is set in the environment inherited by VS Code/Tomcat.
- Confirm the cluster is running, the database user/password are correct, and the laptop's IP is on the Atlas IP Access List.

### ClassNotFoundException
- Confirm the MongoDB driver JARs under `WebContent/WEB-INF/lib` are present.

### 404 Error
- Run **Build, deploy, and run project on Tomcat 9** and keep its terminal open.
- Use `http://localhost:8080/miniproject/`, not plain `localhost`.
- Check Tomcat's console if the app still returns an error.

---

## Default Configuration

- Database: `miniproject` (or `MONGODB_DATABASE`)
- Connection: `MONGODB_URI` environment variable
- Web App: http://localhost:8080/miniproject/

## Deploy on Render with Docker

The root `Dockerfile` compiles the Java sources as Java 8 bytecode, deploys the
`WebContent` application to Tomcat 9, and serves it at `/`. Render can build this
image directly from the repository; no separate frontend service is required.

1. Push the `Dockerfile` and the intended project changes to GitHub. Do not push
   `.env` or any real credentials.
2. In Render, create a **Web Service** connected to the repository and branch.
   Select **Docker**, use the repository root as the build context, and choose a
   region near the MongoDB Atlas cluster.
3. Add these environment variables in the Render service settings:
   - `MONGODB_URI`: the Atlas connection URI
   - `MONGODB_DATABASE`: `miniproject`
4. Configure Atlas Network Access to allow the Render service's outbound
   connection. Prefer the service's documented outbound IP ranges. Avoid
   `0.0.0.0/0` for sensitive data.
5. Deploy, inspect the Render logs, and test registration, login, uploads, and
   retrieval using disposable data.

The Docker image listens on Render's `PORT` (default `10000`). Render's free
service can spin down after inactivity and has limited resources; review the
[current free-plan limits](https://render.com/docs/free) before deploying.
See the [Render Docker guide](https://render.com/docs/docker) for current
dashboard options.

Do not treat this project as production-ready. The current authentication code
contains a hard-coded admin credential check, and user passwords are stored as
plain text. Remove the default admin access and implement password hashing
before using real accounts or files on a publicly accessible deployment.