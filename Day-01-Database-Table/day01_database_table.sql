use college;
drop table student;
drop table student_db;
create table students (
student_id int primary key, student_name varchar(50), age int, course varchar(50) not null, marks int);
INSERT INTO students 
Values(1,'Anu',	21,	'BCA',	85),
(2,'Ravi',	22,'BTech',	90),
(3,	'Priya',	20	,'BBA',	78),
(4	,'Kiran',	21	,'BTech',	95),
(5	,'Sneha',	22	,'BCA',	88);

/*display all students */
select * from students;

/*select only names of students */
select student_name from students;

/*Display student names and marks.*/
select student_name,marks from students;

/*Display student IDs and courses.*/
select student_id, course from students;

SELECT * from students;

/*Insert one additional student of your choice.*/

select * from students;
