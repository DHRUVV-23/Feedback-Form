# Student Feedback Management System 🎓

A simple, beginner-friendly **Student Feedback Form web application** designed specifically for college academic mini-projects (BCA, BSc IT/CS, B.Tech, BE, MCA).

This project demonstrates the classic **Model-View-Controller (MVC)** architectural pattern using **Java Servlets, JSP, JDBC, MySQL, HTML5/CSS3, and React.js** on **Apache Tomcat**.

---

## 📌 Project Overview

In colleges and universities, student feedback is an essential mechanism for academic auditing and teaching quality improvement. This web application provides:
1. **A Student Portal:** Allows students to evaluate faculty teaching across 6 standardized criteria using an intuitive 1–5 rating system with comments.
2. **An Administrator Portal:** Allows department heads/teachers to log in securely, view aggregated ratings, read student feedback, filter records, and delete outdated entries.

---

## 🛠️ Technology Stack

| Layer | Technology | Purpose |
|---|---|---|
| **Frontend View** | HTML5, CSS3, JavaScript | Clean, responsive college card design |
| **UI Components** | React.js 18 (via CDN) | Interactive 1–5 rating component (no Node.js needed) |
| **Server-Side Pages** | JSP (JavaServer Pages) | Dynamic rendering of feedback records and summaries |
| **Controller** | Java Servlets (Jakarta Servlet 6.0) | HTTP request handling, form validation, routing |
| **Data Access** | JDBC (Java Database Connectivity) | Direct database communication using `PreparedStatement` |
| **Database** | MySQL | Relational database (`student_feedback_db`) |
| **Web Server** | Apache Tomcat 10.1+ / 10.0+ | Servlet container & HTTP web server |
| **Build Tool** | Apache Maven | Dependency management & `.war` file generation |

> [!NOTE]
> **No Heavy Frameworks Used:** This project intentionally avoids Spring Boot, Hibernate, Node.js backends, or cloud databases so that any student can easily understand, modify, and defend every line of code during their viva examination.

---

## 📂 Project Structure

```
Student-Feedback-System/
├── pom.xml                               # Maven project configuration & dependencies
├── database.sql                          # MySQL schema, tables, and demo seed data
├── README.md                             # Project documentation & viva guide
│
├── src/main/java/                        # Java Backend Source Code
│   ├── controller/                       # Controller Layer (Servlets)
│   │   ├── FeedbackServlet.java          # Handles student feedback submission
│   │   ├── AdminLoginServlet.java        # Authenticates admin & creates session
│   │   ├── AdminDashboardServlet.java    # Fetches feedback records & metrics
│   │   ├── DeleteFeedbackServlet.java    # Deletes feedback by ID
│   │   └── LogoutServlet.java            # Invalidates admin session
│   │
│   ├── dao/                              # Data Access Object Layer
│   │   ├── DBConnection.java             # Establishes MySQL JDBC connection
│   │   └── FeedbackDAO.java              # PreparedStatements for CRUD operations
│   │
│   └── model/                            # Model Layer (POJOs)
│       ├── Feedback.java                 # Feedback entity model
│       └── Admin.java                    # Admin entity model
│
├── src/main/webapp/ (and WebContent/)    # Presentation Layer (JSP & Static Assets)
│   ├── WEB-INF/
│   │   └── web.xml                       # Deployment descriptor & servlet mappings
│   ├── index.jsp                         # College Home / Landing Page
│   ├── feedback.jsp                      # Student feedback form with React rating cards
│   ├── success.jsp                       # Submission confirmation screen
│   ├── admin-login.jsp                   # Admin sign-in screen
│   ├── admin-dashboard.jsp               # Admin dashboard with metrics & feedback table
│   ├── css/
│   │   └── style.css                     # Modern college theme styling
│   └── js/
│       └── script.js                     # Client validation & modal interaction
```

---

## 🔄 System Architecture & Communication Flow

```
[Student / Browser]
       │
       ▼ (1) HTTP GET /feedback.jsp
[Apache Tomcat Web Server] ──► Serves feedback.jsp
       │
       ▼ (2) Browser executes React UI
[React Component via CDN] ──► Interactive 1-5 rating cards & validation
       │
       ▼ (3) HTTP POST /FeedbackServlet (Form Submission)
[Java Servlet (Controller)] ──► FeedbackServlet validates parameters
       │
       ▼ (4) Calls DAO Method
[FeedbackDAO.java (Model/DAO)] ──► Uses DBConnection.java (JDBC API)
       │
       ▼ (5) PreparedStatement
[MySQL Database] ──► Persists record into student_feedback_db
       │
       ▼ (6) Response Forward
[success.jsp] ──► Displays submission confirmation summary
```

---

## ⚙️ Software Requirements

Ensure you have the following installed on your machine (Windows, macOS, or Linux):
1. **Java Development Kit (JDK):** Version 17, 21, or newer.
2. **Apache Tomcat:** Version 10.1.x or 10.0.x (Supports `jakarta.servlet`).
3. **MySQL Server:** Version 8.0 or newer (or MySQL Workbench / XAMPP MySQL).
4. **IDE:** Eclipse IDE for Enterprise Java and Web Developers OR IntelliJ IDEA Ultimate.

---

## 🗄️ Step 1: Database Setup (MySQL)

1. Open **MySQL Command Line Client** or **MySQL Workbench**.
2. Run the provided [`database.sql`](file:///Users/dhruv/Documents/Blood-Bank/database.sql) script:

```sql
source /path/to/database.sql;
```
*(Or simply open `database.sql`, copy all contents, paste into MySQL Workbench or phpMyAdmin SQL tab, and click **Execute**).*

### Verifying Tables Created:
- Database: `student_feedback_db`
- Tables:
  1. `students_feedback` (Stores student name, roll no, department, 6 question ratings, comments, date)
  2. `admin` (Stores admin credentials)

---

## 🔑 Step 2: Configure MySQL Password in Java

Open [`src/main/java/dao/DBConnection.java`](file:///Users/dhruv/Documents/Blood-Bank/src/main/java/dao/DBConnection.java) and verify your MySQL password:

```java
private static final String DB_URL = "jdbc:mysql://localhost:3306/student_feedback_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
private static final String DB_USER = "root";
private static final String DB_PASSWORD = "root"; // <-- Change to your MySQL password (e.g., "root", "admin", or "")
```

---

## 🚀 Step 3: How to Run the Project

### Option A: Running in Eclipse IDE (Recommended for College Viva)

1. Open Eclipse IDE for Enterprise Java.
2. Click **File** ➔ **Import...** ➔ **Existing Maven Projects** ➔ Select the project folder ➔ Click **Finish**.
3. Configure Apache Tomcat Server in Eclipse:
   - Click the **Servers** tab at the bottom.
   - Right-click ➔ **New** ➔ **Server**.
   - Select **Apache Tomcat v10.1 Server**, browse to your installed Tomcat folder, and click **Finish**.
4. Run the Project:
   - Right-click on the project in Project Explorer.
   - Select **Run As** ➔ **Run on Server**.
   - Select your configured Tomcat server and click **Finish**.
5. Eclipse will launch the application in its internal browser or visit:
   `http://localhost:8080/student-feedback/`

---

### Option B: Running in IntelliJ IDEA

1. Open IntelliJ IDEA.
2. Click **File** ➔ **Open...** ➔ Select the project folder.
3. Add Tomcat Configuration:
   - Go to **Run** ➔ **Edit Configurations...**
   - Click **+** ➔ Select **Tomcat Server** ➔ **Local**.
   - Under the **Deployment** tab, click **+** ➔ **Artifact** ➔ Select `student-feedback:war exploded`.
   - Set Application context to `/student-feedback`.
4. Click the green **Run** button (Shift + F10).
5. Open your browser at: `http://localhost:8080/student-feedback/`

---

### Option C: Standalone Deployment (Without IDE)

You can build and deploy the application in 30 seconds using Maven Wrapper:

1. Open terminal/command prompt in the project root:
   ```bash
   # On macOS / Linux:
   ./mvnw clean package

   # On Windows:
   mvnw.cmd clean package
   ```
2. A file named `student-feedback.war` will be created inside the `target/` directory.
3. Copy `target/student-feedback.war` into your Tomcat installation directory's `webapps/` folder:
   - Windows: `C:\Program Files\Apache Software Foundation\Tomcat 10.1\webapps\`
   - macOS: `/usr/local/Cellar/tomcat/10.1.x/libexec/webapps/`
4. Start Apache Tomcat (`bin/startup.bat` on Windows or `bin/startup.sh` on macOS/Linux).
5. Open browser at: `http://localhost:8080/student-feedback/`

---
  
## 🔐 Administrator Credentials

| Field | Value |
|---|---|
| **Admin Login URL** | `http://localhost:8080/student-feedback/admin-login.jsp` |
| **Username** | `admin` |
| **Password** | `admin123` |

*(Note: Pre-seeded in the `admin` table in `database.sql` for viva demonstration).*

---

## 📋 Evaluation Parameters & Ratings

The feedback form evaluates faculty members on 6 core criteria:
1. **Concept Clarity:** Faculty explains concepts clearly.
2. **Encouragement:** Faculty encourages questions and active participation.
3. **Syllabus Coverage:** Faculty completes the syllabus properly on time.
4. **Teaching Methodology:** Faculty uses suitable teaching methods and examples.
5. **Punctuality:** Faculty is punctual and regular to classes.
6. **Overall Satisfaction:** Overall satisfaction with the teaching quality.

**Rating Scale:**
- `1` = Poor
- `2` = Fair
- `3` = Good
- `4` = Very Good
- `5` = Excellent

---

## 🎓 College Viva Questions & Answers

Be prepared to answer these common questions during your practical exam:

### Q1: What is the architecture of this application?
> **Answer:** It follows the **MVC (Model-View-Controller)** architectural pattern:
> - **Model:** `Feedback.java` and `Admin.java` represent the data entities.
> - **View:** JSP files (`index.jsp`, `feedback.jsp`, `admin-dashboard.jsp`) render the HTML user interface.
> - **Controller:** Java Servlets (`FeedbackServlet`, `AdminLoginServlet`, etc.) process user requests, perform validations, invoke DAO methods, and route responses.

### Q2: Why did you use `PreparedStatement` instead of `Statement`?
> **Answer:** 
> 1. **Security:** `PreparedStatement` automatically escapes input values using parameterized placeholders (`?`), completely preventing **SQL Injection attacks**.
> 2. **Performance:** PreparedStatement queries are pre-compiled by the database engine, improving query execution efficiency.

### Q3: How does React work without Node.js in this project?
> **Answer:** React 18 is loaded via lightweight CDN script tags directly in `feedback.jsp`. It renders interactive rating cards on the client side without needing Node.js, Webpack, or npm build pipelines, while traditional HTML forms submit seamlessly to Java Servlets.

### Q4: How is Admin Authentication and Session handled?
> **Answer:** When an admin enters valid credentials, `AdminLoginServlet` calls `request.getSession(true)` to create an `HttpSession` object and sets the attribute `session.setAttribute("adminUser", username)`. Subsequent dashboard requests verify this session; if absent, the user is redirected to `admin-login.jsp`. When logging out, `session.invalidate()` destroys the session.

### Q5: What is the difference between `Tomcat 9` and `Tomcat 10`?
> **Answer:** Tomcat 9 uses Java EE specifications (`javax.servlet.*`), whereas Tomcat 10+ uses Jakarta EE specifications (`jakarta.servlet.*`). This project uses modern Jakarta EE 10. (If running on Tomcat 9, change `jakarta.servlet` imports to `javax.servlet`).

---

## 🔮 Future Enhancements

- PDF report generation for faculty performance reviews.
- Graphical charts (e.g. Bar charts / Pie charts) for rating distribution.
- Anonymous OTP authentication via student college email.
- Faculty individual login to view personal feedback scores.
