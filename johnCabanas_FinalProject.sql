/*************************************************
Name: John Cabanas
Class: BCS 360
Assignemnt: Final Project
Description: Walmart Storage Warehouse Facilities 
Date: 4/29/23
*************************************************/

USE cabaj7
GO;

CREATE SCHEMA FinalProj;


---------------------------------------------------------------CREATES TABLES---------------------------------------------------------------
-- creates ADDRESS table

CREATE TABLE FinalProj.ADDRESS 
(
    AddressID INT NOT NULL IDENTITY(1, 1) PRIMARY KEY, 
    AddStreetNumber INT NOT NULL, 
    AddStreetName VARCHAR(60) NOT NULL, 
    AddCity VARCHAR(60) NOT NULL,
    AddState CHAR(2) NOT NULL, 
    AddZip INT NULL, 
    Country CHAR(2) NOT NULL
);


-- creates CATEGORY table
CREATE TABLE FinalProj.CATEGORY
(
    CategoryID INT NOT NULL IDENTITY(1, 1) PRIMARY KEY, 
    CategoryName VARCHAR(40) NOT NULL,
    CategoryDescription VARCHAR(60) NULL
);


-- creates WAREHOUSE table
CREATE TABLE FinalProj.WAREHOUSE 
(
    WarehouseID	INT	NOT NULL IDENTITY(1, 1) PRIMARY KEY,
    WarehouseName VARCHAR(60) NOT NULL,
    CurrentCapacity	INT NULL,
    MaxCapacity INT NULL,
    AddressID INT NOT NULL REFERENCES FinalProj.ADDRESS(AddressID)
);


-- creates VENDOR table
CREATE TABLE FinalProj.VENDOR
(
    VendorID INT NOT NULL IDENTITY(1, 1) PRIMARY KEY,
    VendorName VARCHAR(60) NOT NULL,
    AddressID INT NOT NULL REFERENCES FinalProj.ADDRESS(AddressID)
);


-- creates EMPLOYEE table
CREATE TABLE FinalProj.EMPLOYEE
(
    EmployeeID INT NOT NULL IDENTITY(1, 1) PRIMARY KEY,	
    FirstName VARCHAR(60) NOT NULL,
    LastName VARCHAR(60) NOT NULL,
    Title VARCHAR(40) NOT NULL,
    HireDate DATETIME NOT NULL,
    WarehouseID	INT NOT NULL REFERENCES FinalProj.WAREHOUSE(WarehouseID)
);


-- creates PRODUCT table
CREATE TABLE FinalProj.PRODUCT
(
    ProductID INT NOT NULL IDENTITY(1, 1) PRIMARY KEY,
    ProductDescription VARCHAR(40) NULL,
    UnitPrice MONEY NULL,
    CategoryID INT NOT NULL REFERENCES FinalProj.CATEGORY(CategoryID),
    VendorID INT NOT NULL REFERENCES FinalProj.VENDOR(VendorID)
);


-- creates INVENTORY table
CREATE TABLE FinalProj.INVENTORY
(
    InventoryID INT NOT NULL IDENTITY(1, 1) PRIMARY KEY,
    CurrentQuantity INT NULL,
    QuantityLimit INT NULL,
    WarehouseID	INT	NOT NULL REFERENCES FinalProj.WAREHOUSE(WarehouseID),
    ProductID INT NOT NULL REFERENCES FinalProj.PRODUCT(ProductID)
);


-- creates ORDERS table
CREATE TABLE FinalProj.ORDERS
(
    OrderID	INT	NOT NULL IDENTITY(1, 1) PRIMARY KEY,
    Status CHAR(2) NOT NULL,
    Total MONEY	NULL,
    OrderDate DATETIME NULL,
    CompletionDate DATETIME NULL,
    WarehouseID INT NOT NULL REFERENCES FinalProj.WAREHOUSE(WarehouseID),
    VendorID INT NOT NULL REFERENCES FinalProj.VENDOR(VendorID)
);


-- creates ORDERITEMS table
CREATE TABLE FinalProj.ORDERITEMS
(
    OrderItemsID INT NOT NULL IDENTITY(1, 1) PRIMARY KEY,
    Quantity INT NULL,
    SubTotal MONEY NULL,
    OrderID	INT	NOT NULL REFERENCES FinalProj.ORDERS(OrderID),
    ProductID INT NOT NULL REFERENCES FinalProj.PRODUCT(ProductID)
);


-- creates INVOICE table
CREATE TABLE FinalProj.INVOICE
(
    InvoiceID INT NOT NULL IDENTITY(1, 1) PRIMARY KEY,
    SubTotal MONEY NOT NULL,
    Tax	MONEY NOT NULL,
    BulkDiscount MONEY NULL,
    TotalAmount	MONEY NOT NULL,
    OrderID	INT	NOT NULL REFERENCES FinalProj.ORDERS(OrderID)
);
--------------------------------------------------------------------------------------------------------------------------------------------

---------------------------------------------------------------INSERTS DATA-----------------------------------------------------------------



INSERT INTO FinalProj.ADDRESS (AddressID, AddStreetNumber, AddStreetName, AddCity, AddState, AddZip, Country)
VALUES (1, 2121, 'Birchwood Blvd', 'Fort Calhoun', 'NE', 68023, 'US'),
       (2, 1919, 'Elmwood St', 'Merrill', 'MI', 48637, 'US'),
       (3, 1717, 'Maplewood Ave', 'Santa Ana', 'CA', 92704, 'US'),
       (4, 17, 'Eastwood Hill', 'New Hyde Park', 'NY', 11040, 'US'),
       (5, 89, 'Golf Junction', 'Valley Stream', 'NY', 11580, 'US'),
       (6, 4600, 'Buckley Rd', 'Liverpool', 'NY', 13088, 'US'),
       (7, 550, 'Enterprise Avenue', 'Waverly', 'NY', 14892, 'US'),
       (8, 930, 'County Route 64', 'Elmira', 'NY', 14903, 'US'),
       (9, 45, 'Lakeview Park', 'Albany', 'NY', 12205, 'US');


INSERT INTO FinalProj.CATEGORY (CategoryID, CategoryName, CategoryDescription)
VALUES (1, 'Electronics', 'Products related to electronics and technology'),			
       (2, 'Clothing', 'Products related to clothing'),
       (3, 'Beauty', 'Products related to personal care and beauty');


INSERT INTO FinalProj.WAREHOUSE(AddressID, WarehouseName, CurrentCapacity, MaxCapacity)
VALUES (8, 'Walmart Distribution Center #6071', 120000, 200000),
       (6, 'Walmart Distribution Center #6088', 20000, 50000),
       (7, 'Walmart Distribution Center #6070', 60000, 150000);


INSERT INTO FinalProj.VENDOR(AddressID, VendorName)
VALUES (1, 'Calhoun Supply Company'),
       (3, 'Ana''s Finest'),	
       (2, 'Top Rate Imports');	


INSERT INTO FinalProj.EMPLOYEE(WarehouseID, FirstName, LastName, Title, HireDate)
VALUES (3, 'Morgen', 'Marzelle', 'Manager', '2010-03-24'),
       (1, 'Leelah', 'Batts', 'Manager', '2016-06-12'),
       (2, 'Jerone', 'Merrick', 'Manager', '2005-11-02'),
       (1, 'Mark', 'Simonini', 'Receiver', '2016-12-10'),
       (1, 'Eran', 'Hutson', 'Stocker', '2001-03-25'),
       (1, 'Early', 'Cordingley', 'Stocker', '2004-07-11'),
       (1, 'Art', 'Champain', 'Material Handler', '2005-05-30'),
       (2, 'Delmer', 'Lasci', 'Receiver', '2010-02-20'),
       (2, 'Homere', 'Sartain', 'Stocker', '2008-07-10'),
       (2, 'Sammie', 'Esler', 'Stocker', '2021-11-15'),
       (2, 'Elita', 'Peaker', 'Material Handler', '2012-03-19'),
       (3, 'Anthea', 'Murray', 'Receiver', '2020-01-30'),
       (3, 'Dallon', 'Deftie', 'Stocker', '2014-08-14'),
       (3, 'Torry', 'Grugerr', 'Stocker', '2020-11-06'),
       (3, 'Amalita', 'Trebbett', 'Material Handler', '2012-12-23');


INSERT INTO FinalProj.PRODUCT(CategoryID, VendorID, ProductDescription, UnitPrice)
VALUES (3, 3, 'Shampoo', 7.50),
       (2, 2, 'Jeans', 35.00),
       (2, 2, 'T-Shirt', 10.97),
       (1, 1, 'Headphones', 12.00),
       (3, 3, 'Facial Cleanser', 8.20),
       (2, 3, 'Jacket', 120.00),
       (1, 1, 'Smart TV', 312.99);


INSERT INTO FinalProj.INVENTORY(WarehouseID, ProductID, CurrentQuantity, QuantityLimit)
VALUES (1, 1, 1000, 3000),
       (1, 2, 2000, 5000),
       (1, 3, 2000, 5000),
       (1, 4, 3000, 10000),
       (1, 5, 3000, 8000),
       (1, 6, 1000, 4000),
       (1, 7, 100, 500),
       (2, 1, 300, 2000),
       (2, 2, 450, 2500),
       (2, 3, 450, 2500),
       (2, 4, 1000, 8000),
       (2, 5, 2000, 6000),
       (2, 6, 200, 3000),
       (2, 7, 100, 400),
       (3, 1, 100, 1000),
       (3, 2, 200, 2000),
       (3, 3, 200, 2000),
       (3, 4, 500, 4000),
       (3, 5, 400, 3000),
       (3, 6, 100, 1000),
       (3, 7, 100, 300);



INSERT INTO FinalProj.ORDERS(WarehouseID, VendorID, Status, Total, OrderDate, CompletionDate)
VALUES (1, 3, 'i', 12794.00, '2023-01-12', NULL),
       (2, 2, 'c', 4410.00, '2023-01-20', '2023-01-28'),
       (3, 2, 'c', 750.00, '2023-02-20', '2023-03-01'),
       (2, 1, 'c', 15649.50, '2023-02-27', '2023-03-07'),
       (1, 3, 'i', 9600.00, '2023-03-10', NULL);


INSERT INTO FinalProj.ORDERITEMS(OrderID, ProductID, Quantity, SubTotal)
VALUES (1, 4, 300, 3600.00),
       (1, 3, 200, 2194.00),
       (4, 7, 50, 15649.50),
       (1, 2, 200, 7000.00),
       (2, 1, 100, 750.00),
       (2, 4, 100, 1200.00),
       (2, 5, 300, 2460.00),
       (3, 1, 100, 750.00),
       (5, 6, 80, 9600.00);


INSERT INTO FinalProj.INVOICE(OrderID, SubTotal, Tax, BulkDiscount, TotalAmount)
VALUES (2, 4410.00, 374.85, 100.00, 4684.85),
       (3, 750.00, 63.75, 50.00, 763.75),
       (4, 15649.50, 1330.21, 400.00, 16579.70);


--------------------------------------------------------------------------------------------------------------------------------------------



------------------------------------------------------------Triggers------------------------------------------------------------------
-- triggers to prevent unauthorized UPDATEs to WAREHOUSE tables for this proof of concept database that is limited to the three warehouse locations already entered
CREATE TRIGGER FinalProj.tRestrictWarehouse
ON FinalProj.WAREHOUSE
AFTER INSERT, UPDATE
AS
BEGIN
	-- doesn't allow warehouse name to be changed
	IF UPDATE(WarehouseName) OR UPDATE(AddressID)
		BEGIN
			RAISERROR('Not authorized to update the name or address in this table! Still in testing phase.', 16, 1);
			ROLLBACK; -- undoes UPDATE
		END;
	-- doesn't allow new warehouses to be entered
	IF EXISTS (SELECT * FROM INSERTED)
		BEGIN
			RAISERROR('Not authorized to insert new warehouses this table! Still in testing phase.', 16, 1);
			ROLLBACK; -- undoes UPDATE
		END;
END;

-- updates warehouse capacity once the inventory is increased/decreased to keep both tables accurate
CREATE TRIGGER FinalProj.tUpdateWarehouseCapacity
ON FinalProj.INVENTORY
AFTER UPDATE
AS
BEGIN
DECLARE @WarehouseID INT = (SELECT WarehouseID FROM INSERTED);

IF UPDATE(CurrentQuantity)  -- updates warehouse current capacity if the inventory current quantity is increased
	BEGIN 
		DECLARE @QuantityDiff INT = (SELECT CurrentQuantity FROM INSERTED) - (SELECT CurrentQuantity FROM DELETED);

		UPDATE FinalProj.WAREHOUSE
		SET CurrentCapacity = CurrentCapacity + @QuantityDiff
		WHERE WarehouseID = @WarehouseID;
	END;
-- checks to make sure that SUM of the QuantityLimit for the warehouse after the update does not exceed the WAREHOUSE MaxCapacity
ELSE IF UPDATE(QuantityLimit)   
    BEGIN 
		DECLARE @LimitDiff INT = (SELECT QuantityLimit FROM INSERTED) - (SELECT QuantityLimit FROM DELETED);
        DECLARE @CurrentInventoryMax INT = (SELECT SUM(QuantityLimit) FROM FinalProj.INVENTORY WHERE WarehouseID = @WarehouseID);

        -- compares the result of the update to the MaxCapacity of the warehouse
        IF @CurrentInventoryMax + @LimitDiff > (SELECT MaxCapacity FROM FinalProj.WAREHOUSE WHERE WarehouseID = @WarehouseID)
            BEGIN
                RAISERROR('New maximum capacity for this product in the selected warehouse would exceed naximum warehouse capacity.', 16, 1);
                ROLLBACK;
            END;
	END;
END;


-- trigger that adds order to invoice once marked as completed
CREATE TRIGGER FinalProj.tCreateInvoice
ON FinalProj.ORDERS
AFTER UPDATE
AS
BEGIN

DECLARE @OrderID INT = (SELECT OrderID FROM INSERTED);

-- checks if the order status was changed to c and if the order id doesn't exist already as an invoice
IF UPDATE(Status) AND (SELECT Status FROM INSERTED) = 'c' AND  NOT EXISTS (SELECT * FROM FinalProj.INVOICE WHERE OrderID = @OrderID)
	BEGIN
        -- if status is changed to 'c' and the CompletionDate is NULL, then current date will be entered as CompletionDate
        IF (SELECT CompletionDate FROM INSERTED) IS NULL
        BEGIN
            UPDATE FinalProj.ORDERS
            SET CompletionDate = GETDATE()
            WHERE OrderID = @OrderID;
		END;

        DECLARE @Total MONEY = (SELECT Total FROM INSERTED);
        DECLARE @Tax MONEY =  @Total * 0.085;
		DECLARE @BulkDiscount MONEY = 0.00;

        INSERT INTO FinalProj.INVOICE(OrderID, SubTotal, Tax, BulkDiscount, TotalAmount)
        VALUES (@OrderID, @Total, @Tax, 0.00, FinalProj.CalcTotal(@Total, @Tax, @BulkDiscount));
	 END;
END;
--------------------------------------------------------------------------------------------------------------------------------------------



--------------------------------------------------------------Functions----------------------------------------------------------------------
-- calculates subtotal based on quantity of items ordered
CREATE FUNCTION FinalProj.CalcSubTotal
(
    @UnitPrice MONEY, 
    @Qty INT = 1
)
RETURNS MONEY
AS
BEGIN
	RETURN ROUND(@UnitPrice * @Qty, 2);
END;


-- calculates total, accounting for tax and bulk discount
CREATE FUNCTION FinalProj.CalcTotal
(
    @SubTotal MONEY, 
    @TaxAmount MONEY = 0, 
    @BulkDiscount MONEY = 0
)
RETURNS MONEY
AS
BEGIN
    RETURN ROUND(@SubTotal + @TaxAmount - @BulkDiscount, 2);
END;


-- calculates a percentage based on capacity and current stock, rounded to two decimal places
CREATE FUNCTION FinalProj.ItemPercentage
(
    @MaxCapacity INT, 
    @CurrentCapacity INT
)
RETURNS VARCHAR(7)
AS
BEGIN
	DECLARE @Ratio DECIMAL(6,2) =  ROUND(CONVERT(DECIMAL(15,2), @MaxCapacity) / CONVERT(DECIMAL(15,2), @CurrentCapacity) * 100, 2);
	DECLARE @PercentValue VARCHAR(7) = CONVERT(VARCHAR(5),  @Ratio);
    RETURN CONCAT(@PercentValue, '%');
END;
--------------------------------------------------------------------------------------------------------------------------------------------



------------------------------------------------------------------VIEWS----------------------------------------------------------------------
-- displays employee info, inlcuding the warehouse they work in and the location of the warehouse
CREATE VIEW FinalProj.vEmployeeInfo AS
SELECT e.FirstName, 
       e.LastName, 
       e.Title,
       w.WarehouseName,
       CONCAT(AddStreetNumber, ' ', AddStreetName, ' ', AddCity, ', ', AddState, ' ', AddZip) AS WarehouseAddress
FROM EMPLOYEE e
JOIN WAREHOUSE w 
     ON e.WarehouseID = w.WarehouseID
JOIN ADDRESS a 
     ON w.AddressID = a.AddressID;


-- displays stock data of each warehouse
CREATE VIEW FinalProj.vWarehouseStock AS
SELECT w.WarehouseName, 
       w.CurrentCapacity, 
       w.MaxCapacity,
       (SELECT FinalProj.ItemPercentage(w.CurrentCapacity, w.MaxCapacity)) AS CapacityPercentage,
       p.ProductDescription,
       c.CategoryName,
       i.CurrentQuantity,
       i.QuantityLimit,
       (SELECT FinalProj.ItemPercentage(i.CurrentQuantity, i.QuantityLimit)) AS ItemLimitPercentage
FROM FinalProj.WAREHOUSE w
JOIN FinalProj.INVENTORY i
     ON w.WarehouseID = i.WarehouseID
JOIN FinalProj.PRODUCT p
     ON i.ProductID = p.ProductID
JOIN FinalProj.CATEGORY c
     ON p.CategoryID = c.CategoryID


-- displays popular items based on orders processed for the current year
CREATE VIEW FinalProj.vTopItems AS
SELECT TOP 3 
       p.ProductDescription,
       c.CategoryName,
       SUM(oi.Quantity) AS TotalOrders
FROM FinalProj.PRODUCT p
JOIN FinalProj.CATEGORY c 
     ON p.CategoryID = c.CategoryID
JOIN FinalProj.ORDERITEMS oi
     ON p.ProductID = oi.ProductID
JOIN FinalProj.ORDERS o 
     ON oi.OrderID = o.OrderID
WHERE YEAR(o.OrderDate) = YEAR(GETDATE())
GROUP BY p.ProductDescription, c.CategoryName
ORDER BY SUM(oi.Quantity) DESC;


-- shows the products that each vendor supplies
CREATE VIEW FinalProj.vProductSupplier AS
SELECT v.VendorName, 
       p.ProductDescription, 
       c.CategoryName,
       p.UnitPrice 
FROM FinalProj.VENDOR v
JOIN FinalProj.PRODUCT p 
     ON v.VendorID = p.VendorID
JOIN FinalProj.CATEGORY c
     ON p.CategoryID = c.CategoryID

--------------------------------------------------------------------------------------------------------------------------------------------------



----------------------------------------------------------------STORED PROCEDURES------------------------------------------------------------------

-- handles the insertions and data validation of an order with a single product into the ORDERS, ORDERITEMS, INVENTORY, 
-- and INVOICE, along with the (if Status marked as 'c').
CREATE PROC FinalProj.spPlaceOrder
        @VendorID INT,
        @WarehouseID INT,
        @ProductID INT,
        @Quantity INT = 1,
        @BulkDiscount MONEY =  0.00,
        @Status CHAR(2) = 'i',
        @CompletionDate DATE = NULL
AS
BEGIN
-- checks for proper status input
IF LOWER(@Status) <> 'i' AND LOWER(@Status) <> 'c'
    BEGIN
        RAISERROR('Error processing request. Invalid Status input. (Use only the letter i or c)', 16, 1);
    END;
-- checks to see if the IDs entered exist 
ELSE IF NOT EXISTS (SELECT * FROM FinalProj.WAREHOUSE WHERE WarehouseID = @WarehouseID)
    OR NOT EXISTS (SELECT * FROM FinalProj.VENDOR WHERE VendorID = @VendorID)
    OR NOT EXISTS (SELECT * FROM FinalProj.PRODUCT WHERE ProductID = @ProductID)
    BEGIN 
        RAISERROR('Error processing request. Make sure that the WarehouseID, VendorID, and ProductID entered exist.', 16, 1);
    END;
-- verifies if vendor supplies requested product
ELSE IF NOT EXISTS (SELECT * FROM FinalProj.PRODUCT WHERE VendorID = @VendorID AND ProductID = @ProductID)
    BEGIN 
        RAISERROR('Error processing request. Vendor does not supply requested product. Use a different vendor or product.', 16, 1);
    END;
-- verifies that quantity entered is non-negative and not null , also assures that the entered quantity doesn't esceed the limit for that item in the assigned warehouse
ELSE IF @Quantity < 1 OR (SELECT QuantityLimit FROM FinalProj.INVENTORY WHERE WarehouseID = @WarehouseID AND ProductID = @ProductID) 
        <  @Quantity + (SELECT CurrentQuantity FROM FinalProj.INVENTORY WHERE WarehouseID = @WarehouseID AND ProductID = @ProductID)
        OR @Quantity IS NULL
    BEGIN
        RAISERROR('Error processing request. Quantity must be at least 1 and cannot exceed the limit for that item in the specified warehouse.', 16, 1);
    END;
ELSE
BEGIN
        DECLARE @SubTotal MONEY = (SELECT FinalProj.CalcSubTotal((SELECT UnitPrice FROM FinalProj.PRODUCT WHERE ProductID = @ProductID), @Quantity));
        DECLARE @Total MONEY =  (SELECT FinalProj.CalcTotal(@SubTotal, DEFAULT, DEFAULT));
        DECLARE @OrderDate DATE = CONVERT(DATE, GETDATE());
        SET @Status = LOWER(@Status)    -- assures that the input is entered as a lower case

        -- assumes that user forgot to enter @CompletionDate after marking status as complete, sets @CompletionDate to current date
        IF @Status = 'c' AND @CompletionDate IS NULL    
        BEGIN
            SET @CompletionDate = @OrderDate;
        END;

        -- inserts valid data into the ORDERS table
        INSERT INTO FinalProj.ORDERS(WarehouseID, VendorID, Status, Total, OrderDate, CompletionDate)
        VALUES (@WarehouseID, @VendorID, @Status, @Total, @OrderDate, @CompletionDate);

        DECLARE @OrderID INT = SCOPE_IDENTITY(); -- retrieve the last ID that was generated (OrderID from ORDERS in this case)

        -- inserts the data into the ORDERITEMS table
        INSERT INTO FinalProj.ORDERITEMS(OrderID, ProductID, Quantity, SubTotal)
        VALUES (@OrderID, @ProductID, @Quantity, @SubTotal);


        -- updates inventory count for product the a warehouse after order is processed. Prevents going over capacity 
        -- by updating inventory to properly reflect the incoming items
        UPDATE FinalProj.INVENTORY
        SET CurrentQuantity = CurrentQuantity + @Quantity
        WHERE WarehouseID = @WarehouseID AND  ProductID = @ProductID;


        -- inserts invoice data if status was entered as 'c'
        IF @Status = 'c' 
        BEGIN
            DECLARE @Tax MONEY = ROUND(@SubTotal * 0.085, 2);
            DECLARE @TotalAmount MONEY = (SELECT FinalProj.CalcTotal(@Total, @Tax, @BulkDiscount));

            INSERT INTO FinalProj.INVOICE(OrderID, SubTotal, Tax, BulkDiscount, TotalAmount)
            VALUES (@OrderID, @SubTotal, @Tax, @BulkDiscount, @TotalAmount);
        END;
    END;
END;


-- adds more items to an existing order and adjusts order total accordingly along with the invetory count
CREATE PROC FinalProj.spAddToOrder
    @OrderID INT,
    @ProductID INT,
    @Quantity INT = 1
AS
BEGIN
-- checks if order exists
IF NOT EXISTS (SELECT * FROM FinalProj.ORDERS WHERE OrderID = @OrderID)
    BEGIN
        RAISERROR('Invalid input, OrderID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks if the product exists
ELSE IF NOT EXISTS (SELECT * FROM FinalProj.PRODUCT WHERE ProductID = @ProductID)
    BEGIN
        RAISERROR('Invalid input, ProductID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks for valid quantity input
ELSE IF @Quantity < 1 OR @Quantity IS NULL
    BEGIN
        RAISERROR('Invalid input, no negative values allowed.', 16, 1);
    END;
-- checks to see if the order is already marked as completed
ELSE IF (SELECT Status FROM FinalProj.ORDERS WHERE OrderID = @OrderID) = 'c'
    BEGIN
        RAISERROR('Invalid input, you cannot add more items to a completed order.', 16, 1);
    END;
-- compares VendorID associated with order and verifies that the vendor sells the item you want to add to the order
ELSE IF NOT EXISTS (SELECT * FROM FinalProj.PRODUCT WHERE ProductID = @ProductID 
                    AND VendorID = (SELECT VendorID FROM FinalProj.ORDERS WHERE OrderID = @OrderID))  
    BEGIN
        RAISERROR('Error processing request. Vendor does not supply requested product. Use a product that the vendor supplies or create a new Order for another vendor.', 16, 1);
    END;
-- compares the QuantityLimit of that item for the specified warehouse to the CurrentQuantity + the quantity you want to add 
ELSE IF (SELECT DISTINCT(QuantityLimit) FROM FinalProj.INVENTORY WHERE WarehouseID = (SELECT WarehouseID FROM FinalProj.ORDERS WHERE OrderID  = @OrderID) AND ProductID = @ProductID) 
        <  @Quantity + (SELECT CurrentQuantity FROM FinalProj.INVENTORY WHERE WarehouseID = (SELECT WarehouseID FROM FinalProj.ORDERS WHERE OrderID  = @OrderID) AND ProductID = @ProductID) 
    BEGIN
        RAISERROR('Invalid input, amount entered would exceed the capacity for that item in the warehouse.', 16, 1);
    END;    
ELSE
    BEGIN
        DECLARE @UnitPrice MONEY = (SELECT UnitPrice FROM FinalProj.PRODUCT WHERE ProductID = @ProductID);
        DECLARE @SubTotal MONEY = (SELECT FinalProj.CalcSubTotal(@UnitPrice, @Quantity));
        DECLARE @WarehouseID INT = (SELECT WarehouseID FROM FinalProj.ORDERS WHERE OrderID = @OrderID);

        -- inserts data into ORDERITEMS
		IF EXISTS (SELECT * FROM FinalProj.ORDERITEMS WHERE OrderID = @OrderID AND ProductID = @ProductID)
			BEGIN
				UPDATE FinalProj.ORDERITEMS
				SET Quantity = Quantity + @Quantity
				WHERE OrderID = @OrderID AND ProductID = @ProductID;
			END;
		ELSE
			BEGIN
				INSERT INTO FinalProj.ORDERITEMS(OrderID, ProductID, Quantity, SubTotal)
				VALUES (@OrderID, @ProductID, @Quantity, @SubTotal);
			END;
			

        -- updates order total based on product and quanitty ordered
        UPDATE FinalProj.ORDERS
        SET Total = Total + @SubTotal
        WHERE OrderID = @OrderID;

        UPDATE FinalProj.INVENTORY
        SET CurrentQuantity = CurrentQuantity + @Quantity
        WHERE ProductID = @ProductID AND WarehouseID = @WarehouseID;
    END;
END;



-- updates order status, gives error if attempt to chaneg the status of a completed order
CREATE PROC FinalProj.spUpdateOrderStatus
    @OrderID INT,
    @Status CHAR(2) = 'c'
AS
BEGIN
-- checks if the current status is already marked as complete
IF (SELECT Status FROM ORDERS WHERE OrderID = @OrderID) = 'c'
    BEGIN
        RAISERROR('Cannot change status of completed order.', 16, 1);
    END;
-- checks if the OrderId entered exists
ELSE IF NOT EXISTS (SELECT * FROM FinalProj.ORDERS WHERE OrderID = @OrderID)
    BEGIN
        RAISERROR('Invalid input, OrderID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks for valid status input
ELSE IF LOWER(@Status) <> 'i' AND LOWER(@Status) <> 'c'
    BEGIN   
        RAISERROR('Error processing request. Invalid Status input. (Use only the letter i or c)', 16, 1);
    END;
ELSE
    BEGIN
        UPDATE FinalProj.ORDERS
        SET Status = LOWER(@Status)
        WHERE OrderID = @OrderID
    END;
END;


-- updates invoice bulk discount
CREATE PROC FinalProj.spUpdateInvoiceDiscount
    @InvoiceID INT,
    @BulkDiscount MONEY
AS
BEGIN
-- checks if the InvoiceID exists
IF NOT EXISTS (SELECT * FROM FinalProj.INVOICE WHERE InvoiceID = @InvoiceID)
    BEGIN
        RAISERROR('Invalid input, InvoiceID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks if amount entered is negative or greater than the total amount of the order
ELSE IF @BulkDiscount < 0.00 OR @BulkDiscount > (SELECT TotalAmount FROM FinalProj.INVOICE WHERE InvoiceID = @InvoiceID)
    BEGIN
        RAISERROR('Invalid input, please insert a positive amount that does not exceed the total amount.', 16, 1);
    END;
ELSE
    BEGIN
        UPDATE FinalProj.INVOICE
        SET BulkDiscount = @BulkDiscount,
		    TotalAmount = TotalAmount - @BulkDiscount
        WHERE InvoiceID = @InvoiceID;
    END;
END;



--adds a new product and inserts them into each warehouse invetory
CREATE PROC FinalProj.spNewProduct
    @CategoryID INT,
    @VendorID INT,
    @ProductDescription VARCHAR(40),
    @UnitPrice MONEY = NULL
AS
BEGIN
-- checks if category entered exists
IF NOT EXISTS (SELECT * FROM FinalProj.CATEGORY WHERE CategoryID = @CategoryID)
    BEGIN
         RAISERROR('Invalid input, CategoryID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks if vendor exists
ELSE IF NOT EXISTS (SELECT * FROM FinalProj.VENDOR WHERE VendorID = @VendorID)
    BEGIN
        RAISERROR('Invalid input, VendorID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks if UnitPrice is less than zero, will not be triggered if user enters NULL
ELSE IF @UnitPrice < 0.00 
    BEGIN
        RAISERROR('Invalid input, please insert a positive amount.', 16, 1);
    END;
ELSE
    BEGIN
        -- inserts validated data into PRODUCT table
        INSERT INTO FinalProj.PRODUCT(CategoryID, VendorID, ProductDescription, UnitPrice)
        VALUES (@CategoryID, @VendorID, @ProductDescription, @UnitPrice)

        DECLARE @ProductID INT = SCOPE_IDENTITY();    -- obtains the ID of ProductID just entered into PRODUCT
        DECLARE @WarehouseID INT = 1;   -- initial value of WarehouseID
        -- counts the total number of warehouse IDs
        DECLARE @WarehouseIDCount INT = (SELECT COUNT(DISTINCT WarehouseID) FROM FinalProj.WAREHOUSE)   

        -- loops through each distinct warehouse ID to add the new product to their inventory until @WarehouseID = @WarehouseIDCount
        WHILE @WarehouseID <= @WarehouseIDCount
        BEGIN
            INSERT INTO FinalProj.INVENTORY(WarehouseID, ProductID, CurrentQuantity, QuantityLimit)
            VALUES (@WarehouseID, @ProductID, NULL, NULL)

            SET @WarehouseID = @WarehouseID + 1;    -- increments the @WarehouseID value by one after inserting data
        END;
    END;
END;



-- updates product information
CREATE PROC FinalProj.spUpdateProduct
    @ProductID INT,
    @CategoryID INT = NULL,
    @VendorID INT = NULL,
    @ProductDescription VARCHAR(40) = NULL,
    @UnitPrice MONEY = NULL
AS 
BEGIN
-- checks if the product exists
IF NOT EXISTS (SELECT * FROM FinalProj.PRODUCT WHERE ProductID = @ProductID)
    BEGIN
        RAISERROR('Invalid input, ProductID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks if UnitPrice is a non-negative number
ELSE IF @UnitPrice < 0.00
    BEGIN
        RAISERROR('Invalid input, please insert a positive amount.', 16, 1);
    END;
ELSE
    BEGIN
        IF @CategoryID IS NULL
            BEGIN
                SET @CategoryID = (SELECT CategoryID FROM FinalProj.PRODUCT WHERE ProductID = @ProductID);
            END;
        IF @VendorID IS NULL
            BEGIN
                SET @VendorID = (SELECT VendorID FROM FinalProj.PRODUCT WHERE ProductID = @ProductID);
            END;
        IF @ProductDescription IS NULL
            BEGIN
                SET @ProductDescription = (SELECT ProductDescription FROM FinalProj.PRODUCT WHERE ProductID = @ProductID);
            END;
        IF @UnitPrice IS NULL
            BEGIN
                SET @UnitPrice = (SELECT UnitPrice FROM FinalProj.PRODUCT WHERE ProductID = @ProductID);
            END;

        UPDATE FinalProj.PRODUCT
        SET CategoryID = @CategoryID,
            VendorID = @VendorID,
            ProductDescription = @ProductDescription,
            UnitPrice = @UnitPrice
        WHERE ProductID = @ProductID;
    END;
END;





-- adds a new vendor to the database
CREATE PROC FinalProj.spAddVendor
    @AddressID INT,
    @VendorName VARCHAR(60)
AS
BEGIN
IF NOT EXISTS (SELECT * FROM FinalProj.ADDRESS WHERE AddressID = @AddressID)
    BEGIN
        RAISERROR('Invalid input, AddressID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
ELSE IF EXISTS (SELECT AddressID FROM FinalProj.WAREHOUSE WHERE AddressID = @AddressID) OR
     EXISTS (SELECT AddressID FROM FinalProj.VENDOR WHERE AddressID = @AddressID)
     BEGIN
        RAISERROR('Invalid input, the address is already in use by either a warehouse or a vendor.', 16, 1);
     END;
ELSE
    BEGIN
        INSERT INTO FinalProj.VENDOR(AddressID, VendorName)
        VALUES (@AddressID, @VendorName);
    END;
END;



-- updates vemdor information
CREATE PROC FinalProj.spUpdateVendor
    @VendorID INT,
    @AddressID INT = NULL,
    @VendorName VARCHAR(60) = NULL
AS
BEGIN
-- checks if vendor exists
IF NOT EXISTS (SELECT * FROM FinalProj.VENDOR WHERE VendorID = @VendorID)
    BEGIN
        RAISERROR('Invalid input, VendorID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks if address exists
ELSE IF NOT EXISTS (SELECT * FROM FinalProj.ADDRESS WHERE AddressID = @AddressID) AND @AddressID IS NOT NULL
    BEGIN
        RAISERROR('Invalid input, AddressID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks if the address ID entered is already in use by a vendor or a warehouse
ELSE IF EXISTS (SELECT AddressID FROM FinalProj.WAREHOUSE WHERE AddressID = @AddressID) OR
     EXISTS (SELECT AddressID FROM FinalProj.VENDOR WHERE AddressID = @AddressID)
     BEGIN
        RAISERROR('Invalid input, the address is already in use by either a warehouse or a vendor.', 16, 1);
     END;
ELSE
    BEGIN
        IF  @AddressID IS NULL
            BEGIN
                SET @AddressID = (SELECT AddressID FROM FinalProj.VENDOR WHERE VendorID = @VendorID);
            END;
        IF  @VendorName IS NULL
            BEGIN
                SET @VendorName = (SELECT VendorName FROM FinalProj.VENDOR WHERE VendorID = @VendorID);
            END;
        
        UPDATE FinalProj.VENDOR
        SET AddressID = @AddressID,
            VendorName = @VendorName
        WHERE VendorID = @VendorID;
    END;
END;



-- updates inventory QuantityLimit
CREATE PROC FinalProj.spUpdateInventoryLimit
    @WarehouseID INT,
    @ProductID INT,
    @QuantityLimit INT
AS
BEGIN
-- checks if warehouse exists
IF NOT EXISTS (SELECT * FROM FinalProj.WAREHOUSE WHERE WarehouseID = @WarehouseID)
    BEGIN
        RAISERROR('Invalid input, WarehouseID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- checks if product exists
ELSE IF NOT EXISTS (SELECT * FROM FinalProj.PRODUCT WHERE ProductID = @ProductID)
    BEGIN
        RAISERROR('Invalid input, ProductID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
-- assures that new limit cannot be negative or less than the current quantity
ELSE IF @QuantityLimit < 0 
     OR @QuantityLimit < (SELECT CurrentQuantity FROM FinalProj.INVENTORY WHERE WarehouseID = @WarehouseID AND ProductID = @ProductID)
    BEGIN
        RAISERROR('Invalid input, new limit cannot be negative or less than the current quantity for that item in the warehouse.', 16, 1);
    END;
ELSE
    UPDATE INVENTORY
    SET QuantityLimit = @QuantityLimit
    WHERE WarehouseID = @WarehouseID AND ProductID = @ProductID;
END;



-- get order details based on id entered along with invoice if it exists
CREATE PROC FinalProj.spGetOrderDetails
    @OrderID INT
AS
BEGIN
IF NOT EXISTS (SELECT * FROM FinalProj.ORDERS WHERE OrderID = @OrderID)
    BEGIN
        RAISERROR('Invalid input, OrderID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
ELSE
    BEGIN
        SELECT o.OrderID, 
               w.WarehouseName AS Destination,
               v.VendorName AS Vendor,
               o.Status, 
               o.OrderDate, 
               o.CompletionDate,
               p.ProductDescription,
               c.CategoryName,
               oi.Quantity,
               o.Total AS [Order Total],
               i.SubTotal AS [Invoice Subtotal],
               i.Tax,
               i.BulkDiscount,
               i.TotalAmount AS [Invoice Total]
        FROM FinalProj.ORDERS o
        JOIN FinalProj.ORDERITEMS oi 
            ON o.OrderID = oi.OrderID 
        LEFT JOIN FinalProj.INVOICE i -- LEFT JOIN done to return a result even if no invoice data exists yet for the OrderID entered
            ON oi.OrderID = i.OrderID
        JOIN FinalProj.WAREHOUSE w 
            ON o.WarehouseID = w.WarehouseID
        JOIN FinalProj.VENDOR v
            ON o.VendorID = v.VendorID
        JOIN FinalProj.PRODUCT p 
            ON oi.ProductID = p.ProductID
        JOIN FinalProj.CATEGORY c
            ON p.CategoryID = c.CategoryID
        WHERE o.OrderID = @OrderID
    END;
END;



-- adds a new address
CREATE PROC FinalProj.spNewAddress
    @AddStreetNumber INT, 
    @AddStreetName VARCHAR(60), 
    @AddCity VARCHAR(60),
    @AddState CHAR(2), 
    @AddZip INT = NULL 
AS
BEGIN
IF EXISTS (SELECT * FROM FinalProj.ADDRESS WHERE AddStreetNumber = @AddStreetNumber AND AddStreetName = @AddStreetName
          AND AddCity = @AddCity AND AddState = @AddState AND AddZip = @AddZip)
    BEGIN
         RAISERROR('Invalid input, this address already exists in our system', 16, 1);
    END;
ELSE
    BEGIN
        INSERT INTO FinalProj.ADDRESS (AddStreetNumber, AddStreetName, AddCity, AddState, AddZip, Country)
        VALUES (@AddStreetNumber, @AddStreetName, @AddCity, @AddState, @AddZip, 'US');
    END;
END;


-- updates an address
CREATE PROC FinalProj.spUpdateAddress
    @AddressID INT,
    @AddStreetNumber INT = NULL, 
    @AddStreetName VARCHAR(60) = NULL, 
    @AddCity VARCHAR(60) = NULL,
    @AddState CHAR(2) = NULL, 
    @AddZip INT = NULL
AS
BEGIN
IF NOT EXISTS (SELECT * FROM FinalProj.ADDRESS WHERE AddressID = @AddressID)
    BEGIN
        RAISERROR('Invalid input, AddressID entered does not exist. Please enter a valid ID.', 16, 1)
    END;
ELSE
    -- these IF statements set the values to their previous values if a value isn't entered
    IF @AddStreetNumber IS NULL
        BEGIN
            SET @AddStreetNumber = (SELECT AddStreetNumber FROM FinalProj.ADDRESS WHERE AddressID = @AddressID);
        END;
    IF @AddStreetName IS NULL
        BEGIN
            SET @AddStreetName = (SELECT AddStreetName FROM FinalProj.ADDRESS WHERE AddressID = @AddressID);
        END;
    IF @AddCity IS NULL
        BEGIN
            SET @AddCity = (SELECT AddCity FROM FinalProj.ADDRESS WHERE AddressID = @AddressID);
        END;
    IF @AddState IS NULL
        BEGIN
            SET @AddState = (SELECT AddState FROM FinalProj.ADDRESS WHERE AddressID = @AddressID);
        END;
    IF @AddZip IS NULL
        BEGIN
            SET @AddZip = (SELECT AddZip FROM FinalProj.ADDRESS WHERE AddressID = @AddressID);
        END;

    UPDATE FinalProj.ADDRESS
    SET AddStreetNumber = @AddStreetNumber, 
        AddStreetName = @AddStreetName, 
        AddCity = @AddCity, 
        AddState = @AddState, 
        AddZip = @AddZip, 
        Country ='US'
    WHERE AddressID = @AddressID;
END;



-- adds a new employee
CREATE PROC FinalProj.spNewEmployee
    @WarehouseID INT,
    @FirstName VARCHAR(60),
    @LastName VARCHAR(60),
    @Title VARCHAR(40)
AS
BEGIN
IF NOT EXISTS (SELECT * FROM FinalProj.WAREHOUSE WHERE WarehouseID = @WarehouseID)
    BEGIN
        RAISERROR('Invalid input, WarehouseID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
ELSE IF EXISTS (SELECT * FROM FinalProj.EMPLOYEE WHERE FirstName = @FirstName AND LastName = @LastName)
    BEGIN
        RAISERROR('Invalid input, this employee already exists in our system', 16, 1);
    END;
ELSE
	DECLARE @HireDate DATETIME = GETDATE();

    BEGIN
        INSERT INTO FinalProj.EMPLOYEE(WarehouseID, FirstName, LastName, Title, HireDate)
        VALUES (@WarehouseID, @FirstName, @LastName, @Title, @HireDate)
    END;
END;



-- updates employee information
CREATE PROC FinalProj.spUpdateEmployee
    @EmployeeID INT,
    @WarehouseID INT = NULL,
    @FirstName VARCHAR(60) = NULL,
    @LastName VARCHAR(60) = NULL,
    @Title VARCHAR(40) = NULL,
    @HireDate DATETIME = NULL
AS
BEGIN
IF NOT EXISTS (SELECT * FROM FinalProj.EMPLOYEE WHERE EmployeeID = @EmployeeID)
    BEGIN
        RAISERROR('Invalid input, EmployeeID entered does not exist. Please enter a valid ID.', 16, 1)
    END;
ELSE IF EXISTS (SELECT * FROM FinalProj.EMPLOYEE WHERE FirstName = @FirstName AND LastName = @LastName)
    BEGIN
        RAISERROR('Invalid input, this employee already exists in our system', 16, 1);
    END;
ELSE
    -- these IF statements set the values to their previous values if a value isn't entered
    IF @WarehouseID IS NULL
        BEGIN
            SET @WarehouseID = (SELECT WarehouseID FROM FinalProj.EMPLOYEE WHERE EmployeeID = @EmployeeID);
        END;
    IF @FirstName IS NULL
        BEGIN
            SET @FirstName = (SELECT FirstName FROM FinalProj.EMPLOYEE WHERE EmployeeID = @EmployeeID);
        END;
    IF @LastName IS NULL
        BEGIN
            SET @LastName = (SELECT LastName FROM FinalProj.EMPLOYEE WHERE EmployeeID = @EmployeeID);
        END;
    IF @Title IS NULL
        BEGIN
            SET @Title = (SELECT Title FROM FinalProj.EMPLOYEE WHERE EmployeeID = @EmployeeID);
        END;
    IF @HireDate IS NULL
        BEGIN
            SET @HireDate = (SELECT HireDate FROM FinalProj.EMPLOYEE WHERE EmployeeID = @EmployeeID);
        END;

    UPDATE FinalProj.EMPLOYEE
    SET WarehouseID = @WarehouseID, 
        FirstName = @FirstName, 
        LastName = @LastName, 
        Title = @Title, 
        HireDate = @HireDate
    WHERE EmployeeID = @EmployeeID;
END;



-- adds a new category
CREATE PROC FinalProj.spNewCategory
    @CategoryName VARCHAR(40),
    @CategoryDescription VARCHAR(60) = NULL
AS
BEGIN
    INSERT INTO FinalProj.CATEGORY(CategoryName, CategoryDescription)
    VALUES (@CategoryName, @CategoryDescription)
END;



-- updates category information
CREATE PROC FinalProj.spUpdateCategory
    @CategoryID INT,
    @CategoryName VARCHAR(40) = NULL,
    @CategoryDescription VARCHAR(60) = NULL
AS
BEGIN
IF NOT EXISTS (SELECT * FROM FinalProj.CATEGORY WHERE CategoryID = @CategoryID)
    BEGIN
        RAISERROR('Invalid input, CategoryID entered does not exist. Please enter a valid ID.', 16, 1);
    END;
ELSE    
    BEGIN
        -- these IF statements set the values to their previous values if a value isn't entered
        IF @CategoryName IS NULL
            BEGIN
                SET @CategoryName = (SELECT CategoryName FROM FinalProj.CATEGORY WHERE CategoryID = @CategoryID);
            END;
        IF @CategoryDescription IS NULL
            BEGIN
                SET @CategoryDescription = (SELECT CategoryDescription FROM FinalProj.CATEGORY WHERE CategoryID = @CategoryID);
            END;

        UPDATE FinalProj.CATEGORY
        SET CategoryName = @CategoryName,
            CategoryDescription = @CategoryDescription
        WHERE CategoryID = @CategoryID;
    END;
END;

/*****************************************Tests for Table data amd Views**********************************************************************/


-- Used to verify successful table creation and data insertion
SELECT * FROM FinalProj.ADDRESS
SELECT * FROM FinalProj.CATEGORY
SELECT * FROM FinalProj.WAREHOUSE
SELECT * FROM FinalProj.VENDOR
SELECT * FROM FinalProj.EMPLOYEE
SELECT * FROM FinalProj.PRODUCT
SELECT * FROM FinalProj.INVENTORY
SELECT * FROM FinalProj.ORDERS
SELECT * FROM FinalProj.ORDERITEMS
SELECT * FROM FinalProj.INVOICE


--verifies view creation
SELECT * FROM FinalProj.vEmployeeInfo
SELECT * FROM FinalProj.vWarehouseStock
SELECT * FROM FinalProj.vTopItems
SELECT * FROM FinalProj.vProductSupplier

/**********************************************************************************************************************************************/

/*****************************************Tests for spPlaceOrder**********************************************************************/

-- will successfully execute, adds data to ORDER, ORDERITEMS, and INVENTORY table
-- all successful executions activate FinalProj.tUpdateWarehouseCapacity trigger when INVENTORY updated to adjust WAREHOUSE CurrentCapacity
EXEC FinalProj.spPlaceOrder  @VendorID = 3, @WarehouseID = 2, @ProductID = 1, @Quantity = 200, @BulkDiscount =  20.00, @Status  = 'i';


-- will successfully execute, C is converted to c, adds data to ORDER, ORDERITEMS, INVOICE, and INVENTORY table
EXEC FinalProj.spPlaceOrder  @VendorID = 3, @WarehouseID = 3, @ProductID = 1, @Quantity = 200, @BulkDiscount =  20.00, @Status  = 'C';


-- will successfully execute, adds data to ORDER, ORDERITEMS, INVOICE, and INVENTORY table
EXEC FinalProj.spPlaceOrder  @VendorID = 3, @WarehouseID = 1, @ProductID = 1, @Quantity = 200, @BulkDiscount =  20.00, @Status  = 'c';


-- will fail, vendor doesn't exist 
EXEC FinalProj.spPlaceOrder  @VendorID = 100, @WarehouseID = 2, @ProductID = 1, @Quantity = 200, @BulkDiscount =  20.00, @Status  = 'i';

-- will fail, warehouse doesn't exist 
EXEC FinalProj.spPlaceOrder  @VendorID = 3, @WarehouseID = 100, @ProductID = 1, @Quantity = 200, @BulkDiscount =  20.00, @Status  = 'i';

-- will fail, invalid status
EXEC FinalProj.spPlaceOrder  @VendorID = 3, @WarehouseID = 1, @ProductID = 1, @Quantity = 200, @BulkDiscount =  20.00, @Status  = 't';

-- will fail, vendors doesn't sell this product 
EXEC FinalProj.spPlaceOrder  @VendorID = 1, @WarehouseID = 1, @ProductID = 5, @Quantity = 200, @BulkDiscount =  20.00, @Status  = 'i';

-- will fail, quantity is negative
EXEC FinalProj.spPlaceOrder  @VendorID = 3, @WarehouseID = 2, @ProductID = 1, @Quantity = -200, @BulkDiscount =  20.00, @Status  = 'i';

-- will fail, quantity is NULL
EXEC FinalProj.spPlaceOrder  @VendorID = 3, @WarehouseID = 2, @ProductID = 1, @Quantity = NULL, @BulkDiscount =  20.00, @Status  = 'i';

-- will fail, quantity will exceed limit set for the item in that warehouse
EXEC FinalProj.spPlaceOrder  @VendorID = 3, @WarehouseID = 1, @ProductID = 1, @Quantity = 3000, @Status  = 'i';

/**********************************************************************************************************************************************/


/**************************************************Tests for spAddToOrder**********************************************************************/

-- will work, inserts/updates data in the ORDERS, INVENTORY, and ORDERITEMS
EXEC FinalProj.spAddToOrder @OrderID = 5, @ProductID = 5, @Quantity = 100;

-- will work, inserts/updates data in the ORDERS, INVENTORY, and ORDERITEMS, since the order and item exists in the ORDERITEM table, the qauntity will be added to the already existing item.
EXEC FinalProj.spAddToOrder @OrderID = 5, @ProductID = 5, @Quantity = 100;

-- will fail, OrderID doesn't exist
EXEC FinalProj.spAddToOrder @OrderID = 100, @ProductID = 2, @Quantity = 100;

-- will fail, ProductID doesn't exist
EXEC FinalProj.spAddToOrder @OrderID = 5, @ProductID = 100, @Quantity = 100;

-- will fail, quantity negative
EXEC FinalProj.spAddToOrder @OrderID = 5, @ProductID = 5, @Quantity = -100;

-- will fail, quantity is null
EXEC FinalProj.spAddToOrder @OrderID = 5, @ProductID = 5, @Quantity = NULL;

-- will fail, cannot add to an order marked as complete
EXEC FinalProj.spAddToOrder @OrderID = 7, @ProductID = 5, @Quantity = 100;

-- will fail, vendor does not sell product entered
EXEC FinalProj.spAddToOrder @OrderID = 5, @ProductID = 4, @Quantity = 100;

-- will fail, quantity exceeds limit for the item in the warehouse that placed the order
EXEC FinalProj.spAddToOrder @OrderID = 5, @ProductID = 5, @Quantity = 30000;

/**********************************************************************************************************************************************/


/**************************************************Tests for spUpdateOrderStatus**********************************************************************/

-- will execute, updates ORDER status and activates FinalProj.tCreateInvoice that creates an invoice once the order is marked as complete
EXEC FinalProj.spUpdateOrderStatus  @OrderID = 5;

-- will fail, order already marked as complete
EXEC FinalProj.spUpdateOrderStatus  @OrderID = 2;

-- will fail, invalid status input
EXEC FinalProj.spUpdateOrderStatus  @OrderID = 5, @Status = 'A';

-- will fail, order doesn't exist
EXEC FinalProj.spUpdateOrderStatus  @OrderID = 100;

/**********************************************************************************************************************************************/

/**************************************************Tests for spUpdateInvoiceDiscount**********************************************************************/
SELECT * FROM FinalProj.INVOICE
-- will execute, updates the invoice bulk discount and the total
EXEC FinalProj.spUpdateInvoiceDiscount @InvoiceID = 5, @BulkDiscount = 30.00;
SELECT * FROM FinalProj.INVOICE

-- will fail, invoice doesn't exist
EXEC FinalProj.spUpdateInvoiceDiscount @InvoiceID = 100, @BulkDiscount = 30.00;

-- will fail, discount is a negative value
EXEC FinalProj.spUpdateInvoiceDiscount @InvoiceID = 5, @BulkDiscount = -30.00;

-- will fail, discount is creater than the total
EXEC FinalProj.spUpdateInvoiceDiscount @InvoiceID = 5, @BulkDiscount = 300000.00;

/**********************************************************************************************************************************************/

/**************************************************Tests for spNewProduct**********************************************************************/

-- will execute, adds a new product and inserts it into each warehouse invetory system 
EXEC FinalProj.spNewProduct @CategoryID = 2, @VendorID = 2, @ProductDescription = 'Boxers', @UnitPrice = 9.50;

-- will fail, category doesn't exist 
EXEC FinalProj.spNewProduct @CategoryID = 100, @VendorID = 2, @ProductDescription = 'Boxers', @UnitPrice = 9.50;

-- will fail, unit price is negative
EXEC FinalProj.spNewProduct @CategoryID = 2, @VendorID = 2, @ProductDescription = 'boxers', @UnitPrice = -9.50;


/**********************************************************************************************************************************************/

/**************************************************Tests for spUpdateProduct**********************************************************************/

-- will execute, any values not entered defaulted into the current values, only the price is changed in this case
EXEC FinalProj.spUpdateProduct @ProductID = 1, @UnitPrice = 9.50;

-- will fail, product doesn't exist
EXEC FinalProj.spUpdateProduct @ProductID = 100, @UnitPrice = 9.50;

-- will fail, price is negative
EXEC FinalProj.spUpdateProduct @ProductID = 1, @UnitPrice = -9.50;

/**********************************************************************************************************************************************/


/**************************************************Tests for spNewAddress, spAddVendor, and spUpdateVendor **********************************************************************/


-- will execute and create a new address for either vendor or warehouse to use
EXEC FinalProj.spNewAddress @AddStreetNumber = 123, @AddStreetName = 'Business Street', @AddCity = 'Plainview', @AddState = 'NY',  @AddZip = 11803;

-- will execute, adds a new vendor
EXEC FinalProj.spAddVendor @AddressID = 10, @VendorName = 'General Goods Inc';

-- will fail, address doesn't exist
EXEC FinalProj.spAddVendor @AddressID = 100, @VendorName = 'General Goods Inc';

-- will fail, address entered already in use
EXEC FinalProj.spAddVendor @AddressID = 1, @VendorName = 'General Goods Inc';

-- will execute, change vendor name and keep same address
EXEC FinalProj.spUpdateVendor @VendorID = 2, @VendorName = 'Ana''s Finest LLC';


/**********************************************************************************************************************************************/

/**************************************************Tests for spUpdateInventoryLimit**********************************************************************/

-- will execute and raise product quantity limit
EXEC FinalProj.spUpdateInventoryLimit @WarehouseID = 1, @ProductID = 1, @QuantityLimit = 4000;

-- will fail, less than the current quantity
EXEC FinalProj.spUpdateInventoryLimit @WarehouseID = 1, @ProductID = 1, @QuantityLimit = 500;

/**********************************************************************************************************************************************/

/**************************************************Tests for spNewEmployee and spUpdateEmployee**********************************************************************/


-- will execute, enters new employee data
EXEC FinalProj.spNewEmployee @WarehouseID = 1, @FirstName = 'Alan', @LastName = 'Batts', @Title = 'Stocker';

-- will execute, updates employee data
EXEC FinalProj.spUpdateEmployee @EmployeeID = 16, @Title = 'Receiver';

/**********************************************************************************************************************************************/

/**************************************************Tests for spNewCategory and spUpdateCategory**********************************************************************/

-- will execute, creates new category
EXEC FinalProj.spNewCategory @CategoryName = 'Appliances', @CategoryDescription = 'Electrical products for kitchen tasks';

-- will execute, updates category name
EXEC FinalProj.spUpdateCategory @CategoryID = 4, @CategoryName = 'Small Appliances';

/*****************************************************************************************************************************************************/

/**************************************************Tests for spGetOrderDetails**********************************************************************/

-- will gather data related to the specified order
EXEC FinalProj.spGetOrderDetails @OrderID = 5;

-- will fail, order doesn't exist
EXEC FinalProj.spGetOrderDetails @OrderID = 300;

/*****************************************************************************************************************************************************/

/**************************************************Tests for trigger tRestrictWarehouseInsert**********************************************************/

-- prevents unathorized updates
UPDATE FinalProj.WAREHOUSE
SET WarehouseName = 'test name'
WHERE WarehouseID = 1;

/*****************************************************************************************************************************************************/
