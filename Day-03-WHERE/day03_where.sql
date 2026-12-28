use college;
show tables;
select * from students;
/*Today learn about where clause*/


/*Display students who scored more than 80*/
select * from students where marks > 80;

/*Display students who scored less than 90.*/
select * from students where marks < 90;

select * from students where marks < 90 AND marks > 80;

/*3. Display students whose age is 21.*/
select * from students where age = 21;

 /*4.Display students studying BTech.*/
 select * from students where course = 'BTech';


/*5. Display students studying BCA.*/
select * from students where course = 'BCA';
/*6. Display students whose marks are equal to 95.*/
select * from students where marks = 95;
/*7. Display students whose age is greater than 20.*/
select * from students where age >20;
/*8. Display students whose marks are not equal to 88.*/
select*from students where marks != 88;
/*9. Display students whose course is not BTech.*/
select * from students where course != 'BTech';
/*10. Display students whose marks are greater than or equal to 90.*/
select * from students where marks >= 90;