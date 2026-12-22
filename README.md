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

The database contains five main entities:

Table                       Purpose                        
`Department`                Stores university department information 
`Student`                   Stores student information 
`Instructor`                Stores instructor information 
`Course`                    Stores course information 
`Enrollment`                Connects students with the courses they take 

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
├── University_Students_Database_Portfolio.sql
│
└── diagrams/
    └── University Database ERD Infographic.png
```

## ▶️ How to Run the Project

1. Install MySQL and MySQL Workbench.
2. Open `University_Students_Database_Portfolio.sql` in MySQL Workbench.
3. Execute the script.
4. The script creates the `university_db` database and its tables.
5. Sample data and SQL queries are included for testing and reporting.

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
