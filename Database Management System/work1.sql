Create Database id6787077;
Use id6787077;
-- DDL comment type 1: line
/*comment type 2: paragrah */

-- Create table Method 1 (1 Primary Key)
Create table id6787077
(
	ID int not null primary key,
    std_name varchar(100)
);
-- Create table method 2 (Composite)
Create table myStudent2
(
	ID int not null,
	std_Name varchar (100) not null,
	Primary key (ID, std_Name)
);
-- Create table method 3 (Constraint)
Create table myStudent3
(
	ID int not null,
    std_name varchar (100) not null,
    constraint cnt_Std3 primary key (ID, std_name)
);
drop table myStudent4;

-- DDL create FK
Create table myHomework
(
	HID int not null primary key,
    Assignment varchar(100),
    Assigndate datetime,
    SID int,
    Foreign Key (SID) references myStudent (ID),
    Foreign Key (SID) references myStudent2 (ID)
);

-- QL
select * from myStudent4;
-- DML
Insert into myStudent (ID, std_Name)
value (101, "Mr.A");
Insert into myStudent4 (ID)
value (101);
-- modify raw data
Update myStudent4
set std_Name = "Mr.B"
Where ID=101;