/* Today We Will Learn About Aggregate Functions */
/* that are : Count, Sum, AVG, MAX, MIN , Group By, Having */
/*Aggregate Functions are used to perform calculations on multiple rows and display result */
/*COUNT()*/
/*count() function is used to count the total rows based on requirement*/
/* EX: count total students from table*/
use college;
select count(*) as total_students from students;
select count(course) as total_courses from students;

/*SUM()*/
/*It Add All Numeric Values*/
/*ex*/
select SUM(marks) as total_marks from students;

/*AVG()*/
/*calculate the average */
/*ex*/
select avg(marks) as average_marks from students;
select round(avg(marks),2) as average_marks from students;

/*MAX()*/
/* it finds the maximum value from rows */
/*ex*/
select max(marks) as maximum_marks from students;
/*MIN()*/
/*It finds minimum value from rows*/
/*ex*/
select min(marks) as minimum_marks from students;

/* GROUP BY*/
/* The GROUP BY statement is used to group rows that have the same values 
into summary rows, like "Find the number of customers in each country".

The GROUP BY statement is almost always used in conjunction with aggregate functions, 
like COUNT(), MAX(), MIN(), SUM(), AVG(), to perform calculations on each group.
/* 
/*ex: Imagine your college wants to know the average marks of each course separately.*/
select course, avg(marks) as average_marks from students group by course;

/*HAVING */
/*–Filter grouped results*/
/*You already learned WHERE. Now learn the difference between WHERE and HAVING.
- WHERE filters individual rows before grouping.
- HAVING filters groups after grouping.*/
/*Example: Display only courses having more than one student.*/
select course , count(*) as total_students from students group by course having count(*)>1;

/*Part A – Basic aggregate functions*/
/*1. Find the total number of students.*/
select count(*) as total_num_of_students from students;
/*2. Find the total marks of all students.*/
select SUM(marks) as total_marks from students;
/*3. Find the average marks of all students.*/
select AVG(marks) as average_marks from students;
/*4. Find the highest marks.*/
select MAX(marks) as Highest_marks from students;
/*5. Find the lowest marks.*/
select min(marks) as lowest_marks from students;

/*Part B – Aggregate functions with WHERE*/
/*6. Count how many students are studying BCA.*/
select course, count(*) as total_students from students where course = 'BCA';
/*7. Find the total marks of BTech students.*/
select course, sum(marks) as total_marks from students where course = 'BTech';
/*8. Find the average marks of students whose marks are greater than 80.*/
select avg(marks) as average_marks from students where marks>80;
/*9. Find the highest marks among BCA students.*/
select course, max(marks) as highest_marks from students where course = 'BCA';
/*10. Find the lowest marks among students aged 22.*/
select age, min(marks) as minimum_marks from students where age = 22;
/*Part C – GROUP BY*/
/*11. Find the number of students in each course.*/
select course,count(*) as total_students from students group by course;
/*12. Find the average marks for each course.*/
select course, avg(marks) as  average_marks from students group by course;
/*13. Find the highest marks in each course.*/
select  course, max(marks) as maximum_marks from students group by course;
/*14. Find the total marks for each course.*/
select course,sum(marks) as total_marks from students group by course;

/*Part D – HAVING
15. Display courses where the average marks are greater than 85.*/
select course,avg(marks) as average_marks from students group by course having avg(marks)>85;

/*Daily bonus challenges
These are slightly harder. Try solving them without looking at examples.
Challenge level: Interview practice*/
/*Bonus 1: Display the course names where more than one student is enrolled.*/
select course from students group by course having count(*)>1;

/*Bonus 2: Find courses where the total marks are greater than 170.*/
select course from students group by course having sum(marks)>170;

/*Bonus 3: Find the average marks of students aged 21 or above, separately for each course.*/
select course,avg(marks) as average_marks from students where age >= 21 group by course;

/*Bonus 4: Display courses having at least two students and an average mark greater than 85.*/
select course from students group by course  having count(*)>=2 and avg(marks)>85;

/*Bonus 5 – Tricky question: Find the second-highest marks in the students table using SQL.*/
select*from students;
select max(marks) as Second_highest_marks from students where marks <(select max(marks) from students);

 