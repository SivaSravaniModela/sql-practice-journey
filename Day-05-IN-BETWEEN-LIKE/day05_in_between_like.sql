/* Today Topic is IN , BETWEEN , LIKE 
/* IN means it matches any value from given list 
    without using or operator for multpile times like : 
    
    SELECT * FROM students
    WHERE course = 'BTech'
    OR course = 'BCA'
	OR course = 'BBA';
    Using IN we can simply matches the list like:
    
    SELECT * FROM students
    WHERE course IN ('BTech', 'BCA', 'BBA');
    
    */
    
    /*IN questions*/
/*1. Display students studying BTech or BCA using IN.*/
use college;
select * from students;
SELECT * FROM students WHERE course IN('BTech','BCA');
/*2. Display students whose age is 20 or 22.*/
SELECT * FROM students where age IN (20,22);
/*3. Display students whose marks are 85, 90, or 95.*/
SELECT * FROM students where marks IN(85,90,95);
/*4. Display students whose course is NOT BCA or BBA using NOT IN.*/
SELECT * FROM students where course NOT IN ('BCA','BBA');

/*BETWEEN*/
/* The SQL BETWEEN operator selects values within a given range inside a WHERE clause. 
   It is inclusive, meaning both the start and end values are included in the results */
   
   /*BETWEEN questions*/
/*5. Display students whose marks are between 80 and 90.*/
SELECT * FROM students WHERE marks BETWEEN 80 AND 90;
/*6. Display students whose age is between 21 and 22.*/
SELECT * FROM students WHERE age BETWEEN 21 AND 22;
/*7. Display students whose marks are between 85 and 95.*/
SELECT * FROM students where marks between 85 AND 95;

/*LIKE*/
/* LIKE – Search text patterns*/
/*This is very useful in real company databases.
Imagine you have 10,000 employee names and want to find people whose names start with S.*/

/*LIKE pattern	Meaning	Example
'S%'	Starts with S	Sravani
'%U'	Ends with a	Anu
'%ra%'	Contains ra	Sravani
'_a%'	Second letter is a	Ravi
'S____'	Starts with S, exactly 5 characters	Sneha */

/*- % = Any number of characters (including zero).
- _ = Exactly one character.*/

/*LIKE questions*/
/*8. Find students whose names start with S.*/
SELECT * FROM students WHERE student_name LIKE 'S%';
/*9. Find students whose names end with a.*/
SELECT * FROM students WHERE student_name LIKE '%a';
SELECT * FROM students WHERE student_name LIKE '%A'; /*UPPERCASE OR lowercase not a matter*/
/*10. Find students whose names contain the letter r.*/
SELECT * FROM students WHERE student_name LIKE '%r%';
/*11. Find students whose second letter is r.*/
SELECT * FROM students WHERE student_name LIKE '_r%';
/*12. Find students whose names start with S and contain exactly 6 characters.*/
SELECT * FROM students WHERE student_name LIKE 'S______';
/*Bonus interview challenge:

Find students who:
- Study BTech or BCA.
- Have marks between 80 and 95.
- Have names starting with S.*/

SELECT * FROM students WHERE course IN('BTech' , 'BCA') AND (marks BETWEEN 80 AND 95) AND student_name LIKE 'S%';
    