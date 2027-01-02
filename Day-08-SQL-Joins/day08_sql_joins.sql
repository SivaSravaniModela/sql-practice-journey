
/* ==========================================
   DAY 8 - SQL JOINS
   ========================================== */

/* INNER JOIN

INNER JOIN returns only matching records
from both tables.

The matching condition is:
students.course = courses.course_name
*/

/* INNER JOIN example */

SELECT
    s.student_name,
    s.course,
    c.duration_years
FROM students s
INNER JOIN courses c
ON s.course = c.course_name;

/* INNER JOIN using aliases */

SELECT
    s.student_name,
    s.course,
    c.duration_years
FROM students s
INNER JOIN courses c
ON s.course = c.course_name;

/* Practice 1: Display student names
and course durations */

SELECT
    s.student_name,
    c.duration_years
FROM students s
INNER JOIN courses c
ON s.course = c.course_name;

/* Practice 2: Display BTech students
with their course details */

SELECT
    s.*,
    c.*
FROM students s
INNER JOIN courses c
ON s.course = c.course_name
WHERE c.course_name = 'BTech';

/* Practice 3: Display students and
course durations, sorted by marks */

SELECT
    s.student_name,
    s.marks,
    c.duration_years
FROM students s
INNER JOIN courses c
ON s.course = c.course_name
ORDER BY s.marks DESC;
i forgot to save yestradays day 8 sql file today it shows only from this : use college;
/*LEFT JOIN*/
/*LEFT JOIN display all rows from the left table and matching rows from the right table
If there is no match, the right-table columns show NULL.*/
/* INNER JOIN vs LEFT JOIN
INNER JOIN	                    LEFT JOIN
Only matching rows	            All rows from the left table
Unmatched rows are removed	    Unmatched left rows remain
No unmatched NULL rows	         May show NULL values*/
/* Let's create an unmatched record
Currently, every course in students matches a course in courses. To clearly understand LEFT JOIN, let's add one course that has no students.*/
select * from courses;
INSERT INTO courses(course_name,duration_years)
values('MBA',2);
select*from courses;
/*  Your first LEFT JOIN
Here, courses is the left table.*/
select c.course_name,c.duration_years,s.student_name from courses c LEFT JOIN students s on c.course_name = s.course;
/* Display all course names and their student names, including courses that don't have any students.*/
select c.course_name , s.student_name from courses c LEFT JOIN students s on c.course_name = s.course;

/*RIGHT JOIN*/
/*Complete opposite of LEFT JOIN*/
/* RIGHT JOIN returns:
1. All records from the right table, even if they don't have matching records in the left table.
2. Matching records from the left table.
3. If there is no match, the left-table columns display NULL.
In simple words: RIGHT JOIN keeps every row from the table written after the word RIGHT JOIN.*/
select s.student_name,c.course_name,c.duration_years from students s RIGHT JOIN courses c on s.course=c.course_name;
/*LEFT JOIN vs RIGHT JOIN
LEFT JOIN	                              RIGHT JOIN
Keeps all left-table rows	              Keeps all right-table rows
Unmatched right values become NULL	      Unmatched left values become NULL*/
/* Easy memory trick
- LEFT JOIN → Protect the LEFT table.
- RIGHT JOIN → Protect the RIGHT table.
- INNER JOIN → Keep only matching records.*/
SELECT
    s.student_name,
    c.course_name
FROM students s
RIGHT JOIN courses c
ON s.course = c.course_name
ORDER BY c.course_name;

/* CROSS JOIN*
/* CROSS JOIN combines every row from the first table with every row from the second table.

It is also called a Cartesian Product.

Unlike INNER JOIN, CROSS JOIN does not need a matching condition (ON).*/

/* We have:
- students table = 6 records
- courses table = 4 records
   so 6*4=24 rows */
   
   select s.student_name ,c.course_name from students s CROSS JOIN courses c;
   
   /* Where is CROSS JOIN useful?
Imagine an online shopping company:
- 3 shirt colors
- 4 shirt sizes
The company wants to generate every possible color and size combination.

CROSS JOIN can generate all 12 combinations.*/

/* JOIN	What does it return?
INNER JOIN	Only matching records
LEFT JOIN	All left records + matching right records
RIGHT JOIN	All right records + matching left records
CROSS JOIN	Every possible combination*/

/* SELF JOIN*/
/* SELF JOIN means joining a table with itself.

We use SELF JOIN when we want to compare or connect records within the same table.*/
use college;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    manager_id INT
);
INSERT INTO employees
(employee_id, employee_name, manager_id)
VALUES
(1, 'Ravi', NULL),
(2, 'Anu', 1),
(3, 'Priya', 1),
(4, 'Kiran', 2);
select * from employees;
use college;
select e.employee_name as employee, m.employee_name as manager from employees e LEFT JOIN employees m on e.manager_id=m.employee_id;
select * from students s INNER JOIN courses c on s.course=c.course_name;
select s.* from students s INNER JOIN courses c on s.course=c.course_name;
select c.* from students s INNER JOIN courses c on s.course=c.course_name;

/* Part A – INNER JOIN (Questions 1–3)*/
/*Q1. Display student names and their course durations using INNER JOIN.*/
select s.student_name,c.duration_years from students s INNER JOIN courses c on s.course=c.course_name;


/*Q2. Display all student details along with their corresponding course details.

Hint: You can use s.* and c.*.*/
select s.*,c.*from students s INNER JOIN courses c on s.course=c.course_name;

/*Q3. Display students who belong to BTech, along with their course duration.*/
select s.*,c.duration_years from students s INNER JOIN courses c on s.course=c.course_name where s.course='BTech';

/*Part B – LEFT JOIN (Questions 4–6)*/
/*Q4. Display all course names and student names, including courses without students.*/
select c.course_name,s.student_name from courses c LEFT JOIN students s on s.course=c.course_name;

/*Q5. Display all courses and their durations, including courses without students.*/
select s.course,c.duration_years from courses c LEFT JOIN students s on s.course=c.course_name;

/*Q6. Display only courses that have no students enrolled.

Hint: Check for NULL in the student table.*/
select s.*,c.*from courses c LEFT JOIN students s on s.course=c.course_name where s.course is null;

/* Part C – RIGHT JOIN (Questions 7–9)*/
/*Q7. Display all courses and their student names using RIGHT JOIN.*/
select c.course_name,s.student_name from students s RIGHT JOIN courses c on s.course=c.course_name;

/*Q8. Display all course details and matching student details using RIGHT JOIN.*/
select c.*,s.*from students s RIGHT JOIN courses c on s.course=c.course_name;

/*Q9. Display only courses that do not have any matching students using RIGHT JOIN.*/
select c.*,s.* from students s RIGHT JOIN courses c on s.course=c.course_name where s.course is null;

/* Part D – CROSS JOIN (Questions 10–12)*/
/*Q10. Display every possible combination of students and courses.*/
select s.*,c.* from students s CROSS JOIN courses c ;

/*Q11. Display student names and course durations using CROSS JOIN.*/
select s.student_name,c.duration_years from students s CROSS JOIN courses c;

/*Q12. Count the total number of combinations generated by CROSS JOIN.*/
select count(*) from students CROSS JOIN courses ;

/*Part E – SELF JOIN (Questions 13–15)
Use your existing employees table.*/

/*Q13. Display each employee's name and their manager's name.*/
use college;
select e.employee_name as employee , m.employee_name as manager from employees e LEFT JOIN employees m on e.manager_id=m.employee_id;

/*Q14. Display only employees who have managers.*/
select e.employee_name as employee from employees e LEFT JOIN employees m on e.manager_id=m.employee_id where e.manager_id is not null;

/*Q15. Display employees who do not have managers.*/
select e.employee_name from employees e LEFT JOIN employees m on e.manager_id= m.employee_id where e.manager_id is null;

/* Part F – Bonus interview challenges
Challenge level
These questions test whether you can combine multiple SQL concepts.*/

/*Q16. Display student names, course names and durations for students who scored more than 85 marks. Sort by marks in descending order.*/
select s.student_name,c.course_name,c.duration_years from students s RIGHT JOIN courses c on s.course=c.course_name where s.marks>85 order by marks DESC;

/*Q17. Display each course name and the number of students enrolled in that course. Include courses with zero students.*/
select c.course_name, count(student_id) as count_of_students from students s RIGHT JOIN courses c on s.course=c.course_name group by c.course_name;

/*Q18. Find the course with the highest number of enrolled students.*/
select c.course_name ,count(student_id) as enrollment_students from courses c LEFT JOIN students s on s.course=c.course_name group by c.course_name  order by enrollment_students DESC limit 1;

/*Q19. Display all students who are enrolled in courses lasting 4 years.*/
select s.* from students s RIGHT JOIN courses c on s.course=c.course_name where c.duration_years=4;

/*Q20. Display the employee name, manager name and manager ID, sorting employees alphabetically.*/
select * from employees;
select e.employee_name,m.employee_name,m.manager_id from employees e LEFT JOIN employees m on e.manager_id=m.employee_id order by e.employee_name ASC;