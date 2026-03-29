# MedBook Simple - Setup Guide for IntelliJ & Tomcat

## 🎯 Quick Start (5 Minutes)

This is a **beginner-friendly** JSP/Servlet project. No Spring Boot complexity!

---

## 📋 Prerequisites

1. **IntelliJ IDEA** (Community Edition is free)
   - Download: https://www.jetbrains.com/idea/download/

2. **Apache Tomcat 9.0+**
   - Download: https://tomcat.apache.org/download-90.cgi
   - Extract to a folder (e.g., `C:\tomcat` or `/opt/tomcat`)

3. **MySQL Server**
   - Download: https://dev.mysql.com/downloads/mysql/

4. **MySQL Connector JAR**
   - Download: https://dev.mysql.com/downloads/connector/j/
   - Or we'll add it in IntelliJ

---

## ⚙️ Step 1: Setup MySQL Database

### 1.1 Open MySQL Command Line

```bash
mysql -u root -p
```

### 1.2 Create Database and Tables

Copy and paste this entire script:

```sql
CREATE DATABASE IF NOT EXISTS medbook_simple;
USE medbook_simple;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS doctors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO doctors (first_name, last_name, specialization) VALUES
('Ahmed', 'Ben Ali', 'Cardiology'),
('Fatima', 'Karray', 'Dermatology'),
('Mohamed', 'Jebali', 'Neurology'),
('Leila', 'Mansouri', 'Pediatrics'),
('Karim', 'Saidi', 'Orthopedics');
```

### 1.3 Verify

```sql
USE medbook_simple;
SHOW TABLES;
SELECT * FROM doctors;
EXIT;
```

---

## 🚀 Step 2: Open Project in IntelliJ

### 2.1 Open IntelliJ IDEA

### 2.2 Open Project

- Click **File** → **Open**
- Select the `MedBook-Simple` folder
- Click **Open**

### 2.3 Configure Project Structure

- Go to **File** → **Project Structure**
- Click on **Project** (left side)
- Set **Project SDK** to your Java version (11+)
- Click **Apply** → **OK**

---

## 📦 Step 3: Add MySQL Driver

### 3.1 Download MySQL Connector

1. Go to: https://dev.mysql.com/downloads/connector/j/
2. Download the **Platform Independent** version (ZIP)
3. Extract it
4. Find the file: `mysql-connector-java-x.x.x.jar`

### 3.2 Add to Project

1. In IntelliJ, go to **File** → **Project Structure**
2. Click **Libraries** (left side)
3. Click the **+** button → **Java**
4. Select the `mysql-connector-java-x.x.x.jar` file
5. Click **OK** → **Apply** → **OK**

---

## 🔧 Step 4: Configure Tomcat in IntelliJ

### 4.1 Open Run Configurations

- Go to **Run** → **Edit Configurations**

### 4.2 Add Tomcat Server

- Click the **+** button
- Select **Tomcat Server** → **Local**

### 4.3 Configure Tomcat

- **Name:** Tomcat 9 (or any name)
- **Tomcat Home:** Browse and select your Tomcat folder
- **Application Server:** Should auto-select
- Click **OK**

### 4.4 Add Artifact

- Go back to **Run** → **Edit Configurations**
- Select your Tomcat configuration
- Click the **Deployment** tab
- Click the **+** button → **Artifact**
- Select `MedBook-Simple:war`
- Set **Application context** to `/medbook`
- Click **OK**

---

## 🏃 Step 5: Run the Project

### 5.1 Start Tomcat

- Click the **Run** button (green play icon) or press **Shift + F10**
- Wait for Tomcat to start
- You should see: "Tomcat started successfully"

### 5.2 Open in Browser

- Go to: `http://localhost:8080/medbook`
- You should see the MedBook home page

---

## 🧪 Step 6: Test the Application

### 6.1 Register a User

1. Click **Register**
2. Fill in the form:
   - First Name: Ahmed
   - Last Name: Ben Ali
   - Email: ahmed@example.com
   - Phone: 71123456
   - Password: password123
3. Click **Register**

### 6.2 Login

1. Click **Login**
2. Enter your email and password
3. Click **Login**

### 6.3 View Doctors

1. Click **View Doctors**
2. You should see the 5 sample doctors

---

## 📁 Project Structure

```
MedBook-Simple/
├── src/
│   └── com/medbook/
│       ├── servlet/          ← Java servlets
│       │   ├── RegisterServlet.java
│       │   ├── LoginServlet.java
│       │   ├── HomeServlet.java
│       │   ├── DoctorsServlet.java
│       │   └── LogoutServlet.java
│       └── util/
│           └── DBConnection.java
├── web/
│   ├── WEB-INF/
│   │   └── web.xml           ← Tomcat configuration
│   ├── index.jsp             ← Home page
│   ├── register.jsp          ← Registration page
│   ├── login.jsp             ← Login page
│   ├── home.jsp              ← Dashboard
│   └── doctors.jsp           ← Doctors list
├── database.sql              ← Database schema
└── SETUP_GUIDE.md           ← This file
```

---

## 🐛 Common Problems & Solutions

### Problem: "Cannot connect to database"

**Solution:**
1. Make sure MySQL is running
2. Check database credentials in `DBConnection.java`:
   ```java
   private static final String DB_URL = "jdbc:mysql://localhost:3306/medbook_simple";
   private static final String DB_USER = "root";
   private static final String DB_PASSWORD = ""; // Your password here
   ```
3. Update the password if needed
4. Restart Tomcat

### Problem: "MySQL Driver not found"

**Solution:**
1. Make sure you added the MySQL JAR to the project
2. Go to **File** → **Project Structure** → **Libraries**
3. Check if `mysql-connector-java` is listed
4. If not, add it (see Step 3)

### Problem: "Port 8080 already in use"

**Solution:**
1. Change the port in Tomcat configuration:
   - Go to **Run** → **Edit Configurations**
   - Select your Tomcat server
   - Click **Startup/Connection** tab
   - Change **Port** to 8081 (or another free port)
2. Access at: `http://localhost:8081/medbook`

### Problem: "404 Not Found"

**Solution:**
1. Make sure Tomcat is running
2. Check the URL: `http://localhost:8080/medbook`
3. Make sure the application context is set to `/medbook`
4. Check Tomcat logs in IntelliJ console

### Problem: "Compilation errors"

**Solution:**
1. Right-click on the project → **Maven** → **Reload Projects**
2. Or: **File** → **Invalidate Caches** → **Invalidate and Restart**
3. Make sure JDK 11+ is configured

---

## 📝 Features Implemented

✅ User Registration  
✅ User Login  
✅ Session Management  
✅ View Doctors List  
✅ Logout  
✅ Responsive Design  

---

## 🎓 Learning Points

This project teaches you:

1. **JSP** - Dynamic web pages
2. **Servlets** - Backend logic
3. **JDBC** - Database connectivity
4. **HTML/CSS** - Frontend design
5. **Tomcat** - Web server deployment
6. **MySQL** - Database management

---

## 📚 Next Steps

After this works, you can add:

1. Appointment booking
2. User profile editing
3. Admin panel
4. Email notifications
5. Payment integration

---

## 💡 Tips

- **Reload page:** Ctrl + Shift + R (or Cmd + Shift + R on Mac)
- **Debug mode:** Click the bug icon instead of play icon
- **View logs:** Check the console at the bottom of IntelliJ
- **Stop server:** Click the red stop button

---

## ✅ Checklist

- [ ] MySQL installed and running
- [ ] Database created with tables
- [ ] IntelliJ IDEA installed
- [ ] Project opened in IntelliJ
- [ ] MySQL JAR added to project
- [ ] Tomcat configured in IntelliJ
- [ ] Application deployed
- [ ] Can access http://localhost:8080/medbook
- [ ] Can register a user
- [ ] Can login
- [ ] Can view doctors list

---

**Congratulations! You have a working JSP/Servlet application on Tomcat!** 🎉

---

**Last Updated:** March 29, 2026
