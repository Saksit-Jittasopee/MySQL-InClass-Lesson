Drop database if exists myStudent;
Create database if not exists myStudent;

use myStudent;
Create table Student
(
	SID 	int not null primary key,
    std_name varchar(100),
    Birthdate date,
    phone varchar(20)
);

Create table Exam
(
	EID		int	not null primary key,
    SubjCode	char(10),
    ExamDate	date,
    Score 		int,
    SID			int,
    Constraint FK_Exam Foreign Key (SID) References Student(SID)
);
insert into student
values (101, "Somkid", "2001-02-24", "093563446"),
	   (102, "Somsri", "2003-03-12", "092363634"),
       (103, NULL, NULL, NULL);
insert into Exam
values (201, "ITDS221", "2025-07-23", 75, 101),
	    (202, "ITDS221", "2025-07-23", 89, 102),
        (203, "ITDS222", "2025-07-18", NULL, NULL);
 
 select year(curdate()) - year(BrithDate) as Age, 
	Std_Name as StudentName from student;
 select year(curdate()), curdate();
 select * from student;
 select * from exam;
 
 -- Natural Join, Cross Join
 select S.SID, E.SID from student S, exam E
 order by S.SID;
 
 -- Inner Join
 select S.SID, E.SID, S.Std_Name, S.BirthDate,
 E.subjCode, E.Examdate
 from student S, exam E
 where S.SID=E.SID;
 
 -- Option 2***: Inner join-basic syntax (MODERN ใช้แบบนี้)
 select S.SID, E.SID, S.Std_Name, S.BirthDate,
 E.subjCode, E.Examdate
 from student S Inner Join exam E ON S.SID=E.SID;
 
 -- Outer Join
 
 -- Left Outer Join
  select S.SID, E.SID, S.Std_Name, S.BirthDate,
 E.subjCode, E.Examdate
 from student S Left Outer Join exam E ON S.SID=E.SID;
 
 -- Not Taking Exam
   select S.SID, E.SID, S.Std_Name, S.BirthDate,
 E.subjCode, E.Examdate
 from student S Left Outer Join exam E ON S.SID=E.SID
 where E.ExamDate is null;
 
  -- Right Outer Join
    select S.SID, E.SID, S.Std_Name, S.BirthDate,
 E.subjCode, E.Examdate
 from student S Right Outer Join exam E ON S.SID=E.SID;
 
 -- Full Join
    select * from student Full Join exam;