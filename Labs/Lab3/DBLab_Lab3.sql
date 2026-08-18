USE [master]
GO
CREATE LOGIN [LoginTest] WITH PASSWORD=N'1', DEFAULT_DATABASE=[master], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
GO


USE [AdventureWorks2012]
GO
CREATE ROLE [Role3]
GO



USE [AdventureWorks2012]
GO
CREATE ROLE [Role3]
GO
use [AdventureWorks2012]
GO
GRANT SELECT ON [HumanResources].[Department] TO [Role3]
GO
use [AdventureWorks2012]
GO
GRANT SELECT ON [HumanResources].[Shift] TO [Role3]
GO
use [AdventureWorks2012]
GO
GRANT SELECT ON [HumanResources].[EmployeePayHistory] TO [Role3]
GO
use [AdventureWorks2012]
GO
GRANT SELECT ON [HumanResources].[Employee] TO [Role3]
GO
use [AdventureWorks2012]
GO
GRANT SELECT ON [HumanResources].[EmployeeDepartmentHistory] TO [Role3]
GO
use [AdventureWorks2012]
GO
GRANT SELECT ON [HumanResources].[JobCandidate] TO [Role3]
GO


use [AdventureWorks2012]
GO
GRANT ALTER ON SCHEMA::[Sales] TO [Role3]
GO
use [AdventureWorks2012]
GO
GRANT INSERT ON SCHEMA::[Sales] TO [Role3]
GO


USE [AdventureWorks2012]
GO
CREATE USER [UserTest] FOR LOGIN [LoginTest]
GO
USE [AdventureWorks2012]
GO
ALTER ROLE [Role3] ADD MEMBER [UserTest]
GO


USE [AdventureWorks2012]
GO
ALTER AUTHORIZATION ON SCHEMA::[db_ddladmin] TO [Role3]
GO
USE [AdventureWorks2012]
GO
ALTER AUTHORIZATION ON SCHEMA::[db_datawriter] TO [Role3]
GO




--with loginTest connection
use AdventureWorks2012;
go

create table Sales.NewTable( ID INT PRIMARY KEY,
Name NVARCHAR(50),
Quantity INT);
go

insert into Sales.NewTable values (1,'product1',100),(2,'product2',150);
go


USE [master]
GO
CREATE LOGIN [LoginRule4] WITH PASSWORD=N'1', DEFAULT_DATABASE=[master], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
GO
USE [AdventureWorks2012]
GO
CREATE USER [UserRole4] FOR LOGIN [LoginRole4]
GO

USE [AdventureWorks2012]
GO
ALTER ROLE [Role4] ADD MEMBER [UserRole4]
GO
use [AdventureWorks2012]
GO
GRANT SELECT ON [Sales].[vSalesPerson] TO [Role4] WITH GRANT OPTION 
GO
use [AdventureWorks2012]
GO
GRANT INSERT ON [Sales].[SalesOrderHeader] TO [Role4] WITH GRANT OPTION 
GO

use [AdventureWorks2012]
GO
GRANT SELECT ON [Sales].[SalesOrderHeader] TO [Role4] WITH GRANT OPTION 
GO


select * from Sales.vSalesPerson
select * from Sales.SalesPerson



grant select on Sales.SalesOrderHeader to Role4;
select * from Sales.SalesOrderHeader
