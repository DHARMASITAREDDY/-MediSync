# MediSync – Hospital Management System

**MediSync** is a Java-based **Hospital Management System** built to manage core hospital operations such as **patient records, doctor details, appointments, authentication, and dashboard management**.
The project uses **Java, JDBC, MySQL, JSP, and Servlets** for building a dynamic web-based hospital management application.

---

##  Features

* **Patient Management**

  * Add and manage patient records
  * View patient details
* **Doctor Management**

  * Add and manage doctor information
  * View doctor records
* **Appointment Management**

  * Book and manage appointments
* **Authentication**

  * User login and signup pages
* **Dashboard**

  * Central dashboard for hospital operations
* **Database Connectivity**

  * Store and retrieve hospital data using **MySQL + JDBC**

---

##  Tech Stack

* **Java**
* **JDBC**
* **MySQL**
* **JSP**
* **Servlets**
* **HTML / CSS**

---

##  Project Structure

```bash
MediSync/
│── src/
│   └── main/
│       ├── java/
│       │   ├── com/hospital/     # Java classes / business logic
│       │   └── util/             # Utility classes / DB connection helpers
│       │
│       └── webapp/
│           ├── META-INF/
│           ├── WEB-INF/
│           ├── appointment.jsp   # Appointment management page
│           ├── dashboard.jsp     # Dashboard page
│           ├── doctor.jsp        # Doctor management page
│           ├── index.jsp         # Landing page
│           ├── login.jsp         # Login page
│           ├── navbar.jsp        # Common navigation bar
│           ├── patients.jsp      # Patient management page
│           └── signup.jsp        # Registration page
│
│── .classpath
│── .project
│── README.md
```

---

##  Modules

### 1. Patient Management

* Add patient records
* View patient details
* Manage patient information

### 2. Doctor Management

* Add doctor details
* View doctor records
* Manage doctor information

### 3. Appointment Management

* Book appointments
* View and manage appointments

### 4. Authentication

* User **Login**
* User **Signup**

### 5. Dashboard

* Central dashboard page for hospital workflow navigation

---

## 🗄️ Database

The project uses **MySQL** as the backend database to store:

* Patient information
* Doctor details
* Appointment records
* User login/signup data

**JDBC** is used to establish connectivity between the Java application and MySQL database.

---

##  How to Run

1. Clone the repository:

   ```bash
   git clone <your-repo-url>
   ```

2. Import the project into **Eclipse **

3. Configure **Apache Tomcat** server

4. Create the required **MySQL database and tables**

5. Update the **database username, password, and connection URL** in your JDBC utility/configuration file

6. Run the project on the server and open it in the browser

---

##  Project Purpose

This project was developed to practice:

* Java web development
* JSP and Servlets
* JDBC database connectivity
* CRUD operations
* Full hospital management workflow design

---

##  Future Improvements

* Add **Admin role / role-based access**
* Add **billing and prescription modules**
* Improve **UI/UX**
* Add **search and filtering**
* Add **reports and analytics dashboard**
* Deploy the project online

---

##  Author

**Dharma Sita Reddy**
GitHub: [DHARMASITAREDDY](https://github.com/DHARMASITAREDDY)
