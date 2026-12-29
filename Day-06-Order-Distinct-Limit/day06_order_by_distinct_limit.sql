/* Today we will learn about "Order By" , "Distinct", "Limit"
/*Order By*/
/*Order by is used to sort out the data in ascending order or descending order*/
/* For Ascending order = "ASC" */
/* For Descending order = "DESC" */
/*ORDER BY */
/*1. Display students from highest marks to lowest marks.*/
use college;
select * from students order by marks DESC;
/*2. Display students from lowest marks to highest marks.*/
select * from students order by marks ASC;
/*3. Display students alphabetically by name.*/
select * from students order by student_name ASC;
/*4. Display students by age from highest to lowest.*/
select * from students order by age DESC;
/*5. Display students by marks descending.*/
select * from students order by marks DESC;

/*Distinct*/
/* in these will remove duplicates and get unique values from data while retrieving*/
/*6. Display all unique courses.*/
select distinct course from students;
/*7. Display all unique ages.*/
select distinct age from students;
/*8. Display all unique marks.*/
select distinct marks from students;

/*LIMIT*/
/*Limit is used to filter the data and restrict the limit of rows*/
/*9. Display only the first 3 students.*/
select * from students limit 3;
/*10. Display the top 3 students based on marks.*/
select * from students order by marks DESC limit 3;
/*11. Display the 2 students with the lowest marks.*/
select * from students order by marks ASC limit 2;
/*12. Display the first 4 student names alphabetically.*/
select student_name from students order by student_name ASC limit 4;

/*Bonus challenge

Write one query to:
- Find BTech and BCA students.
- Marks must be above 80.
- Sort marks from highest to lowest.
- Display only the top 2 students. */

select * from students where course in('BTech' , 'BCA') AND marks>80 order by marks DESC limit 2;