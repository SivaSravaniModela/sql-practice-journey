/* Today learn about AND OR NOT */
use college;
select * from students;

/*1. Display students whose marks are above 80 AND age is above 20.*/
select * from students where marks > 80 AND age > 20;
/*2. Display students studying BTech OR BCA.*/
select * from students where course = 'BTech' or course = 'BCA';
/*3. Display students whose marks are above 90 AND course is BTech.*/
select * from students where marks > 90 AND course = 'BTech';
/*4. Display students whose age is 21 OR marks are 95.*/
select * from students where age = 21 or marks = 95;
/*5. Display students who are NOT studying BCA.*/
select * from students where course <> 'BCA';
select * from students where NOT course = 'BCA';
/*6. Display students whose marks are between 80 and 95 (use AND, not BETWEEN yet).*/
select * from students where marks > 80 and marks < 95;
select * from students where marks between 80 AND 95;
/*7. Display students studying BCA AND marks above 80.*/
select * from students where course = 'BCA' AND marks >80;
/*8. Display students studying BTech OR whose marks are below 80.*/
select * from students where course = 'BTech' or marks < 80;
/*9. Display students whose age is above 20 AND marks are below 90.*/
select * from students where age > 20 and marks < 90;
/*10. Display students who are NOT studying BTech AND marks are above 80.*/
select * from students where NOT course = 'BTech' AND marks > 80;

/*11 Find students who study BTech or BCA, AND whose marks are above 80. *? */
select * from students where( course = 'BTech' or course = 'BCA') AND marks >80;
