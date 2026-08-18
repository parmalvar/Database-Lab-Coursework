select * from (select p.Name as ProductName, r.Name as RegionName, (od.OrderQty* od.UnitPrice) as TotalSales
from Sales.SalesOrderDetail od inner join Sales.SalesOrderHeader oh on od.SalesOrderID = oh.SalesOrderID
inner join Production.Product p on od.ProductID = p.ProductID inner join Sales.SalesTerritory r on oh.TerritoryID = r.TerritoryID) as
SourceTable 
PIVOT(
sum(TotalSales) for RegionName in ([Australia],[France],[Germany],[Canada],[Central],[Northeast],[Northwest],[Southeast],[Southwest],[United Kingdom]))
as PivotTable 
order by ProductName



--2
CREATE FUNCTION 
dbo.GetProductProfitSatatus1 (@Treshold decimal(18,2))
returns Table
as
return( select p.Name as ProductName , sum(od.OrderQty*od.UnitPrice) as TotalSales,
sum(od.OrderQty*(od.UnitPrice-od.UnitPriceDiscount)) as TotalProfit,
case when sum(od.OrderQty*(od.UnitPrice - od.UnitPriceDiscount))< @Treshold then 'unprofitable'else 'profitable'
end as ProfileStatus 
from Sales.SalesOrderDetail od inner join Production.Product p on
od.ProductID = p.ProductID 
group by p.Name);
GO
select * from dbo.GetProductProfitSatatus1(3000000) 
order by ProductName;




--3
CREATE FUNCTION 
dbo.GetFormattedCustomerName3
(@CustomerID int)
returns nvarchar(100)
as begin 
declare @FirstName nvarchar(50),
@LastName nvarchar(50), @FullName nvarchar(100);
select @FirstName= FirstName, @LastName= LastName 
from Sales.Customer c inner join Person.Person p on c.PersonID = p.BusinessEntityID
where c.CustomerID = @CustomerID;

if (@FirstName is null or @LastName is null)
begin return 'Customer:unknown'
end

set @FirstName = dbo.RemoveNumbers(@FirstName);
set @LastName =  dbo.RemoveNumbers(@LastName);

set @FirstName = Lower(@FirstName);
set @LastName =  upper(@LastName);

set @FullName = LTRIM(RTRIM(@FirstName + ' '+ @LastName));
return 'Customer: '+@FullName;
end;
go

CREATE FUNCTION 
dbo.RemoveNumbers
(@input nvarchar(100))
returns nvarchar(100)
as
begin 
declare @output nvarchar(100) = '';
declare @index int = 1;
while @index<= len(@input)
begin 
if substring(@input,@index,1) not like '%[0-9]%'
set @output = @output + SUBSTRING(@input,@index,1);
set @index = @index+1
end
return @output;
end;
go

select CustomerID,dbo.GetFormattedCustomerName3(CustomerID) as FormattedName
from Sales.Customer c inner join Person.Person p on c.PersonID=p.BusinessEntityID
where p.FirstName like 'se%';