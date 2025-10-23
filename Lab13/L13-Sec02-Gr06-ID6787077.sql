use tinycollege;

-- ข้อ 1
select P.emp_fname, COUNT(S.emp_num) as advisee
from Professor P Inner Join Student S ON P.emp_num=S.emp_num
group by P.emp_fname;

-- ข้อ 2
Select P.emp_fname, P.emp_lname, COUNT(C.emp_num) as Num_Classes
From Professor P Left Join Class C ON P.emp_num = C.emp_num
group by P.emp_fname, P.emp_lname
having COUNT(C.emp_num) < 2 
order by P.emp_lname ASC;

-- ข้อ 3
SELECT C.class_code, AVG(stu_gpa) as Avg_GPA
FROM Enroll E Inner Join Class C on E.class_code = C.class_code Inner Join Student S on S.stu_num = E.stu_num
group by C.class_code
order by AVG(stu_gpa) desc limit 3;

-- ข้อ 4
Select S.stu_fname, S.stu_lname, Co.course_code, Co.course_name, E.grade
From Student S Inner Join Enroll E on S.stu_num = E.stu_num Inner Join Class C on E.class_code = C.class_code Inner Join Course Co on C.course_code = Co.course_code
where S.stu_fname LIKE '%Anne%' and S.stu_lname LIKE '%Smithson%';

-- ข้อ 5
Select D.dept_name
From Department D Inner Join Professor P on D.dept_code = P.dept_code
group by D.dept_name
having COUNT(P.dept_code) > 2;

-- ข้อ 6
Select D.dept_name, D.dept_address, COUNT(S.stu_fname) as num_student
From Department D Join Student S on D.dept_code = S.dept_code Join Professor P on D.emp_num = P.emp_num
where p.emp_fname != 'Gerald'
group by D.dept_name, D.dept_address
having count(d.dept_name) > 5;