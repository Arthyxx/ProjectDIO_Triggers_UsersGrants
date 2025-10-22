create database company_lab;
use company_lab;

create table department (
	Dname varchar(50) not null,
    Dnumber int primary key,
    Mgr_ssn char(9),
    Mgr_start_date date
);

create table employee (
	Fname varchar(20),
    Minit char(1),
    Lname varchar(20),
    Ssn char(9) primary key,
    Bdate date,
    Address varchar(100),
    Sex char(1),
    Salary decimal(10,2),
    Super_ssn char(9),
    Dno int,
    foreign key (Super_ssn) references employee(Ssn),
    foreign key (Dno) references department(Dnumber)
);

create table dept_locations (
	Dnumber int,
    Dlocation varchar(50),
    primary key (Dnumber, Dlocation),
    foreign key (Dnumber) references department(Dnumber)
);

create table project (
	Pname varchar(50),
    Pnumber int primary key,
    Plocation varchar(50),
    Dnum int,
    foreign key (Dnum) references department(Dnumber)
);

create table works_on (
	Essn char(9),
    Pno int,
    Hours decimal(3,1),
    primary key(Essn, Pno),
    foreign key (Essn) references employee(Ssn),
    foreign key (Pno) references project(Pnumber)
);

create table dependent (
	Essn char(9),
    Dependent_name varchar(50),
    Sex char(1),
    Bdate date,
    Relationship varchar(25),
    foreign key (Essn) references employee(Ssn)
);

show tables;
