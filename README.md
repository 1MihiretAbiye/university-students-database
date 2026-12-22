# University Students Database

A relational database project designed to manage university departments, students, instructors, courses, and student course enrollments using **MySQL**.

## 📌 Project Overview

This project demonstrates the design and implementation of a relational university database system.

The database organizes academic information into related tables and demonstrates practical SQL concepts including:

- Database and table creation
- Primary and foreign keys
- Data types and constraints
- One-to-many relationships
- Many-to-many relationships
- Data insertion and modification
- Filtering and sorting
- Aggregate functions
- `GROUP BY` and `HAVING`
- `INNER JOIN` and `LEFT JOIN`
- Reporting queries

## 🗂️ Database Structure

| Table | Purpose |
|---|---|
| `Department` | Stores university department information |
| `Student` | Stores student information |
| `Instructor` | Stores instructor information |
| `Course` | Stores course information |
| `Enrollment` | Connects students with the courses they take |

## 🔗 Database Relationships

The database uses the following relationships:

- One **Department** can have many **Students**
- One **Department** can have many **Instructors**
- One **Department** can offer many **Courses**
- One **Instructor** can teach many **Courses**
- A **Student** can enroll in many **Courses**
- A **Course** can have many **Students**
- `Enrollment` acts as the junction table between `Student` and `Course`

### Entity Relationship Diagram

![University Students Database ERD](diagrams/University%20Database%20ERD%20Infographic.png)

## 🛠️ Technologies

- **MySQL**
- **MySQL Workbench**
- **SQL**

## 📂 Project Contents

```text
university-students-database/
│
├── README.md
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_sample_data.sql
│   └── 04_queries_and_reports.sql
│
└── diagrams/
    └── University Database ERD Infographic.png

## ▶️ How to Run the Project

1. Install MySQL and MySQL Workbench.
2. Open the `sql` folder.
3. Run `01_create_database.sql` to create the database.
4. Run `02_create_tables.sql` to create the tables and relationships.
5. Run `03_insert_sample_data.sql` to insert sample data.
6. Run `04_queries_and_reports.sql` to test queries and generate reports.

## 📸 Project Screenshots

### Database Tables
![Database Tables](screenshots/database_tables.png)

### Student–Department JOIN
![Student Department Join](screenshots/student_Department_Join.png)

### Student–Department–Course Report
![Student Department Course Report](screenshots/student_department_course_report.png)

## 📊 Example SQL Reports

The project includes queries for:

- Students by department
- Students enrolled in courses
- Students enrolled in multiple courses
- Courses without enrolled students
- Courses without assigned instructors
- Department and student reports
- Course and enrollment reports

## 🎯 Project Purpose

This project was developed as a practical demonstration of relational database design and SQL programming.

It also serves as a foundation for a future **Full-Stack University/Student Management System**, where this database can be integrated with a web application.

## 👩‍💻 Skills Demonstrated

- Relational database design
- SQL programming
- Database normalization concepts
- Primary and foreign key relationships
- Many-to-many relationship modeling
- Query development
- Data reporting
- MySQL Workbench

---

**Author:** Mihiret Abiye
