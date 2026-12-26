# Online Banking Management System

## 📌 Project Overview

The **Online Banking Management System** is a web-based application developed using Java, Spring MVC, Hibernate, and JPA to manage customer accounts and banking transactions. It provides essential banking operations through a user-friendly web interface with PostgreSQL database integration.

## 🚀 Technologies Used

| Category | Technologies |
|---|---|
| Programming Language | Java 17 |
| Backend | Spring MVC, Hibernate, JPA |
| Frontend | JSP, HTML, CSS |
| Database | PostgreSQL, Neon |
| Build Tool | Maven |
| Server | Apache Tomcat 9 |
| Deployment | Render |

## ✨ Key Features

- **Customer Registration:** Allows customers to register and create accounts.
- **Account Management:** Supports customer account management.
- **Deposit:** Enables customers to deposit money into their accounts.
- **Withdrawal:** Allows customers to withdraw available funds.
- **Balance Enquiry:** Displays the current account balance.
- **Transaction History:** Maintains and displays transaction records.

## 🏗️ Architecture

The application follows the **Model-View-Controller (MVC)** architecture.

- **Model:** Manages customer, account, and transaction entities.
- **View:** JSP pages provide the user interface.
- **Controller:** Spring MVC controllers handle incoming requests.
- **DAO:** Handles database operations using JPA EntityManager.
- **Database:** PostgreSQL stores customer, account, and transaction information.

## 🗄️ Database Configuration

The application uses **PostgreSQL** for persistent data storage and **Neon PostgreSQL** as its cloud database.

Hibernate ORM manages entity persistence through JPA.

## ⚙️ How to Run the Project Locally

1. Clone the repository:

   ```bash
   git clone https://github.com/Bharath-dev630/Online-Banking-Management-System
   ```

2. Import the project into Eclipse as an existing Maven project.

3. Configure PostgreSQL database credentials in `persistence.xml` or your application's database configuration.

4. Create the required database:

   ```sql
   CREATE DATABASE online_banking;
   ```

5. Update Maven dependencies:

   ```bash
   mvn clean install
   ```

6. Configure Apache Tomcat 9 in Eclipse.

7. Run the application on the Tomcat server.

**Prerequisites:**
- Java JDK 17
- Eclipse IDE
- Apache Tomcat 9
- Maven
- PostgreSQL

## ☁️ Deployment

- **Cloud Database:** Neon PostgreSQL
- **Application Hosting:** Render

**Live Application:** https://online-banking-management-system-dit7.onrender.com

## 🔐 Security Note

Do not commit database passwords, credentials, or other sensitive configuration details to GitHub. Keep them outside publicly accessible source code.

## 👨‍💻 Author

Developed as a Java Full Stack development project to demonstrate practical knowledge of Java, Spring MVC, Hibernate, JPA, PostgreSQL, and web application deployment.
