select distinct ST.TerritoryID, ST.Name 
from Sales.SalesTerritory as ST
join Sales.SalesOrderHeader as SOH
on ST.TerritoryID = SOH.TerritoryID
where ST.SalesLastYear>1000
union 
select distinct ST.TerritoryID, ST.Name 
from Sales.SalesTerritory as ST
join Sales.SalesOrderHeader as SOH
on ST.TerritoryID = SOH.TerritoryID
where YEAR(SOH.OrderDate) = 2005


select ST.TerritoryID, ST.Name , count(SOH.SalesOrderID) as OrderCount , AVG(SOH.TotalDue) as AverageOrderSales
from Sales.SalesTerritory as ST
join Sales.SalesOrderHeader as SOH 
on ST.TerritoryID = SOH.TerritoryID
group by ST.TerritoryID,ST.Name
having AVG(SOH.TotalDue)>2000
except 
select ST.TerritoryID, ST.Name , count(SOH.SalesOrderID) as OrderCount , AVG(SOH.TotalDue) as AverageOrderSales
from Sales.SalesTerritory as ST
join Sales.SalesOrderHeader as SOH 
on ST.TerritoryID = SOH.TerritoryID
group by ST.TerritoryID,ST.Name
having count(SOH.SalesOrderID)<50

with SalesByYear as(
select  ST.TerritoryID, ST.Name , YEAR(SOH.OrderDate)  as OrderYear , sum(SOH.TotalDue) as TotalSales
from Sales.SalesTerritory as ST
join Sales.SalesOrderHeader as SOH
on ST.TerritoryID = SOH.TerritoryID
where YEAR(SOH.OrderDate) = 2006 or YEAR(SOH.OrderDate) = 2007
group by ST.TerritoryID , ST.Name, YEAR(SOH.OrderDate)
)
select S2006.TerritoryID, S2006.Name, case 
WHEN S2007.TotalSales > S2006.TotalSales
then 'Grown'
else 'Decreased'
end as GrowthStatus
from SalesByYear as S2006
left join SalesByYear as S2007
on S2006.TerritoryID=S2007.TerritoryID
where S2007.OrderYear=2007
and S2006.OrderYear=2006 

create table Sales_Namerica(
TerritoryID INT,
Name nvarchar(50));
alter table Sales_Namerica
add SalesYTD numeric(15,7);
insert into Sales_Namerica(TerritoryID,Name,SalesYTD)
select distinct ST.TerritoryID, ST.Name ,ST.SalesYTD
from Sales.SalesTerritory as ST
join Sales.SalesOrderHeader as SOH
on ST.TerritoryID = SOH.TerritoryID
where ST.SalesLastYear>1000  and ST.CountryRegionCode = 'US' or  ST.CountryRegionCode = 'CA' 
union 
select distinct ST.TerritoryID, ST.Name ,ST.SalesYTD
from Sales.SalesTerritory as ST
join Sales.SalesOrderHeader as SOH
on ST.TerritoryID = SOH.TerritoryID
where YEAR(SOH.OrderDate) = 2005 and ST.CountryRegionCode = 'US' or  ST.CountryRegionCode = 'CA' ;



alter table Sales_Namerica
add SalesCategory char(4) check (SalesCategory in ('LOW','MID','HIGH'));
declare @AvgSales float;

select @AvgSales= AVG(SOH.TotalDue)
from Sales.SalesTerritory as ST 
join Sales.SalesOrderHeader as SOH
on ST.TerritoryID = SOH.TerritoryID
;

update Sales_Namerica
set SalesCategory = case

when SalesYTD > (select avg(SalesYTD) from Sales_Namerica)
then 'HIGH'

when SalesYTD = (select avg(SalesYTD) from Sales_Namerica)
then 'MID'
else 'LOW'
end;
select * from Sales_Namerica
delete from Sales_Namerica
alter table Sales_Namerica
drop column SalesCategory

