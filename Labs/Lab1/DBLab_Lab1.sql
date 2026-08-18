create table Departments
(
Name varchar(20) not null,
ID char(5) primary key,
Budget numeric(12,2),
Category varchar(15) check(Category in ('Engineering','Science')) 
);

create table Teachers
(
FirstName varchar(10) not null,
LastName varchar(30) not null,
ID char(7),
BirthYear int,
DepartmentID char(5),
Salary numeric(7,2) default 10000.00,
primary key(ID),
FOREIGN KEY (DepartmentID) REFERENCES Departments(ID)
);

create table Students
(
FirstName varchar(10) not null,
LastName varchar(30) not null,
StudentNumber varchar(7) primary key,
BirthYear int,
DepartmentID char(5),
AdvisorId char(7),
FOREIGN KEY (DepartmentID) REFERENCES Departments(ID),
FOREIGN KEY (AdvisorID) REFERENCES Teachers(ID)
);

create table Course
(
Title varchar(20),
ID char(7) primary key,
Credits int,
DepartmentID char(5),
FOREIGN KEY (DepartmentID) REFERENCES Departments(ID)
);

create table Available_courses
(
CourseID char(7),
Semester varchar(10) check(Semester in ('spring', 'fall')),
Year_t int,
ID char(7),
TeacherID char(7),
FOREIGN KEY (TeacherID) REFERENCES Teachers(ID),
FOREIGN KEY (CourseID) REFERENCES Course(ID)
);

create table Taken_courses
(
StudentID varchar(7),
CourseID char(7),
Semester varchar(10) check(Semester in ('spring', 'fall')),
Year_t int,
Grade numeric(4,2),
FOREIGN KEY (CourseID) REFERENCES Course(ID),
FOREIGN KEY (StudentID) REFERENCES Students(StudentNumber)	 
);

create table Prerequisites
(
CourseID char(7) not null,
PrereqID char(7),
FOREIGN KEY (CourseID) REFERENCES Course(ID)
);


INSERT INTO Departments(Name, ID, Budget, Category)
VALUES ('Engineering', 'D001', 1000000.00, 'Science'),
       ('Business', 'D002', 800000.00, 'Engineering'),
       ('Arts', 'D003', 600000.00, 'Engineering');

INSERT INTO Teachers (FirstName, LastName, ID, BirthYear, DepartmentID, Salary)
VALUES ('John', 'Doe', 'T001', 1975, 'D001', 60000.00),
       ('Emily', 'Smith', 'T002', 1980, 'D002', 55000.00),
       ('Michael', 'Johnson', 'T003', 1978, 'D003', 58000.00);
	   
INSERT INTO Students(FirstName, LastName, StudentNumber, BirthYear, DepartmentID, AdvisorID)
VALUES
       ('reza', 'Brown', '123', 2001, 'D003', 'T003'),
       ('behsa', 'Smith', '123456', 2000, 'D001', 'T001'),
       ('farnoosh', 'Johnson', '234567', 1999, 'D002', 'T002'),
       ('ali', 'Brown', '345678', 2003, 'D003', 'T003');

Alter table students add credit int DEFAULT 50 not null;

	   
INSERT INTO Course(ID, Title, Credits, DepartmentID)
VALUES ('1', 'Introduc', 3, 'D001'),
       ('2', 'Marketins', 4, 'D002'),
       ('3', 'Art History', 3, 'D003');


INSERT INTO Available_courses (CourseID, Semester, Year_t, ID, TeacherID)
VALUES (1, 'Fall', 2024, 101, 'T001'),
       (2, 'Spring', 2024, 102, 'T002'),
       (3, 'Fall', 2024, 103,'T003');

INSERT INTO Taken_courses (StudentID, CourseID , Year_t , Grade)
VALUES ('123456' ,1 ,2023 ,13 ),
       ('345678' ,2 ,2023 ,15),
       ('234567' ,3 ,2023 ,17);

INSERT INTO Prerequisites (CourseID , PrereqID)
VALUES (1 ,2 ),
       (2 ,3 );

select p2.prereqID as level1_CourseID,
p1.CourseID as level2_CourseID From Prerequisites p1 join Prerequisites p2 on p1.PrereqID = p2.CourseID;

select * from Taken_courses;
select * from Students;

update Taken_courses 
set Grade = Case 
when Grade + 1.0>20 then 20
else Grade + 1.0 
end
where CourseID in (select ac.CourseID from Available_courses ac where ac.TeacherID = 'T001')

select c.ID,c.Title,c.Credits,c.DepartmentID from Course c join Available_courses ac on c.ID = ac.CourseID where ac.TeacherID = 'T001';


delete  from Prerequisites;

