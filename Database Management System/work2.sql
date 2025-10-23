use mystudent;
Create table studentProfile
(
	ID 	int not null primary key,
    std_name varchar(100),
    Birthdate date,
    phone varchar(20)
);
select * from studentProfile;
insert into studentProfile
values (101, "Test1", "2001-02-24", "093563446"),
	   (102, "Test2", "2003-03-12", "092363634");


select s.ID, Std_Name as "StudentName" , Birthdate as DoB /* attributes จะมีคำว่า  as */
from studentProfile s
where (s.ID > 101) or (s.ID = 101); /* จะโชว์  ID 102 เพราะว่ามากกว่า  ID 101 และจะโชว์ ID 101 เพราะมีการใช้  or แสดงผล  boolean แสดงผลตรรกศาสตร์  */

select (8*3) + (9-2) as myOutput;
select (8*3) + (9-2) as myOutput, s.ID, s.Std_Name as myName
from studentprofile s; /* จำนวน record จะอิงตามจำนวนข้อมูลใน table */

select * from studentprofile where Std_Name is null; /* ใช้ตัวนี้*/
select * from studentprofile where Std_Name = null;
select * from studentprofile where Std_Name is not null; /* ใช้ตัวนี้*/

select ID, Std_Name
from studentprofile
where ID = 101 or ID = 102; -- method 1

select ID, Std_Name
from studentprofile
where ID in (101,102); -- method 2

select ID, Std_Name
from studentprofile
where ID in (select ID from studentprofile)
		and Std_Name is not null; -- method 3 (เลือก  highlighted เฉพาะ  select ID from studentprofile แล้วกดสายฟ้า)
	
select * from (select ID, Std_Name as SN from studentprofile); -- ASC น้อยไปมาก DESC มากไปน้อย