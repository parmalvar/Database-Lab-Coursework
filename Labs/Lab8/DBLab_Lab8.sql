--Q1
begin transaction;
update Person.Person
set FirstName = 'john'
where BusinessEntityID = 1;

update Person.Person
set FirstName = 'jane'
where BusinessEntityID = 2;

save transaction savepoint1;

update Person.Person
set FirstName = 'michael'
where BusinessEntityID = 1;

update Person.Person
set FirstName = 'emily'
where BusinessEntityID = 2;

rollback transaction savepoint1;

select BusinessEntityID,FirstName
from Person.Person
where BusinessEntityID in (1,2);

commit transaction;

--Q2
set transaction isolation level repeatable read;
begin transaction;
select * from Sales.SalesOrderDetail
where ProductID =950;
commit transaction;
--session 1 without commit
update Sales.SalesOrderDetail
set UnitPrice = UnitPrice + 1.00
where ProductID =950



update Sales.SalesOrderDetail
set UnitPrice = UnitPrice + 1.00
where ProductID =950

delete from Sales.SalesOrderDetail
where ProductID =950

--Q3
--session1
begin transaction;
update Production.Product
set Name = Name + 'updatedbytransaction1'
where ProductID = 1;
waitfor delay '00:00:10';

update Sales.SalesOrderHeader
set comment ='transaction1update'
where SalesOrderID =43659;

--session2
begin transaction;
update Sales.SalesOrderHeader
set comment ='transaction2update'
where SalesOrderID =43659;

waitfor delay '00:00:10';

update Production.Product
set Name = Name + 'updatedbytransaction2'
where ProductID = 1;

