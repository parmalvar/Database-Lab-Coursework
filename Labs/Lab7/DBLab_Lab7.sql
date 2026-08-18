sp_configure 'show advanced options', 1;
RECONFIGURE;
Go
sp_configure 'Ad Hoc Distributed Queries', 1;
RECONFIGURE;
GO
exec sp_configure 'Advanced', 1 RECONFIGURE
exec sp_configure 'Ad Hoc Distributed Queries', 1
RECONFIGURE
EXEC master.dbo.sp_MSset_oledb_prop N'Microsoft.ACE.OLEDB.12.0',
N'AllowInProcess', 1
EXEC master.dbo.sp_MSset_oledb_prop N'Microsoft.ACE.OLEDB.12.0',
N'DynamicParameters', 1
GO

create table TempProducts(
ProductID INT,
name varchar(255),
ProductNumber nvarchar(50),
ListPrice Decimal(10,2)
);

bulk insert TempProducts 
from 'C:\Users\ECE-DBLab11\Desktop\NewProductData.csv'
with(
Fieldterminator = ',',
rowterminator = '\n',
firstrow = 2
);

create table NewProducts(
ProductID int primary key,
name nvarchar(255),
ProductNumber nvarchar(50),
ListPrice decimal(10,2)
);

insert into NewProducts(ProductID ,name,ProductNumber,ListPrice)
select ProductID ,name,ProductNumber,ListPrice 
from TempProducts 
where ProductID not in (select ProductID from NewProducts);

select * from NewProducts;


--Q2

-- To enable the feature.
EXEC sp_configure 'xp_cmdshell', 1
GO
-- To update the currently configured value for this feature.
RECONFIGURE
GO


select sod.ProductID , sod.SalesOrderID , sod.OrderQty , sod.UnitPrice , soh.OrderDate
from Sales.SalesOrderDetail sod join Sales.SalesOrderHeader soh on sod.SalesOrderID = soh.SalesOrderID
where Year(soh.OrderDate) = 2008
and month(soh.OrderDate) = 7;


exec xp_cmdshell 'bcp " select sod.ProductID , sod.SalesOrderID , sod.OrderQty , sod.UnitPrice , soh.OrderDate from AdventureWorks2012.Sales.SalesOrderDetail sod join AdventureWorks2012.Sales.SalesOrderHeader soh on sod.SalesOrderID = soh.SalesOrderID where Year(soh.OrderDate) = 2008 and month(soh.OrderDate) = 7" queryout "C:\Users\ECE-DBLab11\Desktop\SalesData_July_2008.csv" -c -t, -T ';


select * into TempSalesData1 
from openrowset(
bulk 'C:\Users\ECE-DBLab11\Desktop\SalesData_July_2008.csv' ,
 SINGLE_CLOB
) as CSVData;

select * from TempSalesData1


--Q3

CREATE TABLE dbo.xmlTable1 (

    ProductName NVARCHAR(250) NULL,

    OrderCount XML NULL,
	OrderDate xml ,
	LineTotal  xml

);

delete from xmlTable1


INSERT INTO dbo.xmlTable1 (ProductName,OrderCount, OrderDate,LineTotal)

SELECT 

    p.Name AS ProductName ,

  
           (select COUNT(od.SalesOrderID) AS OrderCount FOR XML PATH('OrderCount'), TYPE),
           (select MIN(o.OrderDate) AS FirstOrderDate FOR XML PATH('OrderDate'), TYPE),
            (select SUM(o.TotalDue) AS TotalSales FOR XML PATH('LineTotal'), TYPE)
        FROM Production.Product p join 
		Sales.SalesOrderDetail od on od.ProductID = p.ProductID
        JOIN Sales.SalesOrderHeader o ON od.SalesOrderID = o.SalesOrderID 
		group by p.Name

select * from xmlTable1

EXEC xp_cmdshell 'bcp AdventureWorks2012.dbo.xmlTable1 out "C:\Users\ECE-DBLab11\Desktop\xmltest.txt" -T -c -S '