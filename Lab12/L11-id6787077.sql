use tinycollege;
select *
from Professor;

-- ข้อ 1
INSERT INTO Professor(emp_num, emp_fname, emp_lname, emp_dob, dept_code)
VALUES (101, 'Charles', 'Xavier', '1975-05-04', 'CIS');
INSERT INTO Professor(emp_num, prof_extension, emp_fname, emp_lname, emp_dob, dept_code)
VALUES (702, '7702', 'Stephen', 'Strange', '1988-07-04', 'BIO');

-- ข้อ 2
UPDATE Professor
SET prof_extension = '0077'
WHERE emp_num = 101;

-- ข้อ 3
DELETE FROM Professor
WHERE emp_num = 702;

-- ข้อ 4
Select *
From Student;

-- ข้อ 5
Select emp_fname, emp_lname, dept_code
From Professor
Where dept_code = 'CIS';

-- ข้อ 6
Select emp_fname, emp_lname
From Professor
Where emp_fname LIKE '%M%' and emp_lname LIKE '%M%';

-- ข้อ 7
Select stu_fname, stu_lname, dept_code
From Student
Where dept_code = 'ENG'or dept_code = 'ART' or dept_code = 'SOC' or dept_code = 'HIST'
ORDER BY dept_code ASC;

-- ข้อ 8
Select course_code, course_name, (crs_credit*250) as tuition_fee, dept_code
From Course
Where course_name LIKE '%Intro.%'
ORDER BY dept_code ASC;