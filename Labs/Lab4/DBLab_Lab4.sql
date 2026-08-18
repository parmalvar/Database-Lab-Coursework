--2

with TerritoryStat as ( select 
TerritoryID, avg(TotalDue) as avgTotalDue
from Sales.SalesOrderHeader 
group by TerritoryID ),

MaxTotal as(
select max(TotalDue) as MaxTotalDue from Sales.SalesOrderHeader)

select soh.SalesOrderID,
soh.SalesPersonID, soh.TerritoryID,soh.TotalDue
from Sales.SalesOrderHeader soh 
join TerritoryStat on soh.TerritoryID = TerritoryStat.TerritoryID cross join MaxTotal mt where 
soh.TotalDue > TerritoryStat.avgTotalDue and soh.TotalDue<= mt.MaxTotalDue order by soh.TerritoryID,soh.TotalDue;


--3
select SalesOrderID, SalesPersonID, OrderDate,TotalDue, Sum(TotalDue) over(partition by SalesPersonID order by SalesOrderID
rows unbounded preceding ) as RunningTotal_SUM 
from Sales.SalesOrderHeader
order by SalesPersonID,OrderDate


select SalesOrderID, SalesPersonID, OrderDate,TotalDue, Sum(TotalDue) over(partition by SalesPersonID order by SalesOrderID
rows between current row and current row ) as RunningTotal_SUM 
from Sales.SalesOrderHeader
order by SalesPersonID,OrderDate



--4 

select p.ProductID , p.Name as productName ,psc.Name  as productSubcategory, p.ListPrice, rank() over (partition by p.productSubcategoryID order by p.ListPrice desc)
as ListPriceRank, PERCENT_RANK() over (partition by p.productSubcategoryID order by p.ListPrice desc) as percentageRank
from Production.Product p
inner join production.ProductSubcategory psc on p.ProductSubcategoryID = psc.ProductSubcategoryID order by psc.Name , ListPriceRank;

--5
select soh.TerritoryID, soh.SalesPersonID, sum(sod.LineTotal) as TotalSales, sum(soh.SubTotal) as TotalSubTotals
from Sales.SalesOrderHeader soh
inner join Sales.SalesOrderDetail sod on
soh.SalesOrderID = sod.SalesOrderID
group by grouping sets(soh.TerritoryID,soh.SalesPersonID)
having sum(sod.LineTotal) <1000000  order by soh.TerritoryID, soh.SalesPersonID;