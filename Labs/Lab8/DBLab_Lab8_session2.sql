begin transaction;
update Sales.SalesOrderHeader
set comment ='transaction2update'
where SalesOrderID =43659;

waitfor delay '00:00:10';

update Production.Product
set Name = Name + 'updatedbytransaction2'
where ProductID = 1;


update Sales.SalesOrderDetail
set UnitPrice = UnitPrice + 1.00
where ProductID =950