Create Database id6787077;
Use id6787077;
-- DDL comment type 1: line
/*comment type 2: paragrah */

Create table tbl_customer
(
	CUS_ID Int(11) not null primary key,
	CUSFNAME varchar (25) not null,	
	CUSMNAME Varchar(10),	
	CUSLNAME Varchar(25) not null,			
	CUSNINAME Varchar(10) not null,			
	CUSGENDER Char(1) not null,		
	CUSPROVINCE	Varchar(50) not null,			
	CUS_HOUSENO	Char(6) not null,			
	CUS_DISTRICT Varchar(50) not null,			
	CUS_SUBDISTRICT	Varchar(50) not null,			
	CUS_ZIP	Int(5) not null,			
	CUS_TEL	Char(10) not null,			
	CUS_BIRTHDATE Date not null,		
	EMAIL Varchar(50) not null		
);

Create table tbl_order
(
	ORD_ID Int(11) not null primary key,
	ORDDATE	Datetime not null,		
	ORDSTATUS Char(1) not null,		
	ORDPRICE Float not null,	
	ORDDESCRIPTION	Varchar(100) not null,	
	PAYMENTMETHOD Varchar(10) not null,			
	ORD_FID Int,
    Foreign Key (ORD_FID) references tbl_customer (CUS_ID)
);

Create table tbl_product
(
	PRO_ID Int(11) not null primary key,	
	PRONAME	varchar (25) not null,		
	PROPRICE float,	
	PROSTATUS Varchar(25) not null,			
	PRODESCRIPTION	Varchar(10)	
);

Create table order_detail 
(
    ORD_ID int,
    PRO_ID int,
    NOTE Varchar(50),
    PRIMARY KEY (ORD_ID, PRO_ID),
    FOREIGN KEY (ORD_ID) REFERENCES tbl_order(ORD_ID),
    FOREIGN KEY (PRO_ID) REFERENCES tbl_product(PRO_ID)
);