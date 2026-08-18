alter PROCEDURE MonthlySalesReport

    @StartDate DATE,

    @EndDate DATE,

    @CategoryName NVARCHAR(50)

AS

BEGIN

    CREATE TABLE #MonthlySalesReport (

        ProductName NVARCHAR(255),

        Category NVARCHAR(255),

        SalesCount INT,

        TotalRevenue MONEY,

        TotalDiscount MONEY,

        TopCustomer NVARCHAR(255)

    );


    INSERT INTO #MonthlySalesReport

    SELECT

        P.Name AS ProductName,

        PC.Name AS Category,

        SUM(SOD.OrderQty) AS SalesCount,

        SUM(SOD.LineTotal) AS TotalRevenue,

        SUM(SOD.UnitPriceDiscount) AS TotalDiscount,

        (

            SELECT TOP 1

                CONCAT(PER.FirstName, ' ', PER.LastName) AS TopCustomer

            FROM Sales.SalesOrderDetail SOD2

            JOIN Sales.SalesOrderHeader SOH2

                ON SOD2.SalesOrderID = SOH2.SalesOrderID

            JOIN Sales.Customer CU

                ON SOH2.CustomerID = CU.CustomerID

            LEFT JOIN Person.Person PER

                ON CU.PersonID = PER.BusinessEntityID

            WHERE SOD2.ProductID = P.ProductID and SOH2.OrderDate BETWEEN @StartDate AND @EndDate

            GROUP BY PER.FirstName, PER.LastName 

            ORDER BY SUM(SOD2.OrderQty) DESC

        ) AS TopCustomer

    FROM Sales.SalesOrderDetail SOD

    JOIN Sales.SalesOrderHeader SOH

        ON SOD.SalesOrderID = SOH.SalesOrderID

    JOIN Production.Product P

        ON SOD.ProductID = P.ProductID

    JOIN Production.ProductSubcategory PSC

        ON P.ProductSubcategoryID = PSC.ProductSubcategoryID

    JOIN Production.ProductCategory PC

        ON PSC.ProductCategoryID = PC.ProductCategoryID

    WHERE PC.Name = @CategoryName

      AND SOH.OrderDate BETWEEN @StartDate AND @EndDate

    GROUP BY P.Name, PC.Name, P.ProductID;


    SELECT * FROM #MonthlySalesReport;


    DROP TABLE #MonthlySalesReport;

END;

GO


EXEC MonthlySalesReport

    @StartDate = '2005-07-01',

    @EndDate = '2005-07-31',

    @CategoryName = 'Accessories';


		create table InventoryAlert(
		AlertID int identity(1,1) primary key,
		ProductID int not null,
		AlertType nvarchar(50) not null,
		AlertDate Datetime default getDate(),
		Quantity int);

		create trigger trg_insert_ProductInventory
		on Production.ProductInventory		
		after insert
		as 
		begin
		insert into InventoryAlert (ProductID,AlertType,Quantity)
		select ProductID,
		'NEW_PRODUCT',
		Quantity
		from inserted
		end;


		create trigger 
		trg_update_ProductInventory
		on Production.ProductInventory
		after update
		as 
		begin
		insert into InventoryAlert (ProductID,AlertType,Quantity)
		select ProductID,
		'LOW_STOCK',
		Quantity
		from inserted
		where Quantity<10

		insert into InventoryAlert (ProductID,AlertType,Quantity)
		select ProductID,
		'HIGH_STOCK',
		Quantity
		from inserted
		where Quantity>100
		end;

		create trigger 
		trg_delete_ProductInventory
		on Production.ProductInventory
		after delete
		as 
		begin
		insert into InventoryAlert (ProductID,AlertType,Quantity)
		select ProductID,
		'DELETED_PRODUCT',
		Quantity
		from deleted
		end;

		select ProductID from Production.ProductInventory
		insert into  Production.ProductInventory (ProductID,LocationID,Shelf,Bin,Quantity)
		values(997,1,'A',10,50);

		update Production.ProductInventory
		set Quantity = 5
		where ProductID = 997;

		update Production.ProductInventory
		set Quantity = 150
		where ProductID = 997;

		delete from Production.ProductInventory
		where ProductID = 997;

		select * from Production.ProductInventory

		select * from InventoryAlert

