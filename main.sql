CREATE TABLE Customers (
  CustomerID int,
  CustomerName varchar(255),
  ContactName varchar(255),
  Country varchar(255)
);

CREATE TABLE Orders (
  OrderID int,
  CustomerID int,
  OrderDate datetime
);

CREATE TABLE Products (
  ProductID int,
  ProductName varchar(255),
  SupplierID int
);

CREATE TABLE OrderDetails (
  OrderID int,
  ProductID int,
  UnitPrice decimal(10, 2)
);

CREATE TABLE Suppliers (
  SupplierID int,
  SupplierName varchar(255),
  ContactName varchar(255)
);

CREATE TRIGGER trg_insert_order ON Orders
AFTER INSERT
AS
BEGIN
  INSERT INTO OrderDetails (OrderID, ProductID, UnitPrice)
  SELECT i.OrderID, p.ProductID, p.UnitPrice
  FROM inserted i
  JOIN Products p ON i.CustomerID = p.ProductID
  JOIN Suppliers s ON p.SupplierID = s.SupplierID
  WHERE s.Country = 'USA'
  AND p.ProductName = 'Product A'
END

CREATE TRIGGER trg_delete_order ON Orders
AFTER DELETE
AS
BEGIN
  DELETE FROM OrderDetails
  WHERE OrderID IN (SELECT OrderID FROM deleted)
END

INSERT INTO Customers (CustomerID, CustomerName, ContactName, Country)
VALUES (1, 'Customer A', 'John Doe', 'USA'),
       (2, 'Customer B', 'Jane Doe', 'Canada'),
       (3, 'Customer C', 'Bob Smith', 'UK');

INSERT INTO Orders (OrderID, CustomerID, OrderDate)
VALUES (1, 1, '2020-01-01'),
       (2, 1, '2020-01-15'),
       (3, 2, '2020-02-01'),
       (4, 3, '2020-03-01');

INSERT INTO Products (ProductID, ProductName, SupplierID)
VALUES (1, 'Product A', 1),
       (2, 'Product B', 2),
       (3, 'Product C', 3);

INSERT INTO OrderDetails (OrderID, ProductID, UnitPrice)
VALUES (1, 1, 10.99),
       (1, 2, 5.99),
       (2, 1, 9.99),
       (3, 3, 7.99);

INSERT INTO Suppliers (SupplierID, SupplierName, ContactName)
VALUES (1, 'Supplier A', 'John Smith'),
       (2, 'Supplier B', 'Jane Smith'),
       (3, 'Supplier C', 'Bob Johnson');

SELECT * FROM Customers
JOIN Orders ON Customers.CustomerID = Orders.CustomerID
JOIN OrderDetails ON Orders.OrderID = OrderDetails.OrderID
JOIN Products ON OrderDetails.ProductID = Products.ProductID
JOIN Suppliers ON Products.SupplierID = Suppliers.SupplierID
WHERE Suppliers.Country = 'USA'
AND Products.ProductName = 'Product A'

SELECT * FROM OrderDetails
WHERE OrderID = 1

SELECT * FROM Orders
WHERE CustomerID = 1

SELECT * FROM Customers
WHERE CustomerID = 1

SELECT * FROM OrderDetails
WHERE OrderID IN (SELECT OrderID FROM Orders WHERE CustomerID = 1)

SELECT * FROM Products
WHERE ProductID IN (SELECT ProductID FROM OrderDetails WHERE OrderID = 1)

SELECT * FROM Suppliers
WHERE SupplierID IN (SELECT SupplierID FROM Products WHERE ProductID = 1)

SELECT * FROM OrderDetails
WHERE ProductID IN (SELECT ProductID FROM Products WHERE SupplierID = 1)

SELECT * FROM Orders
WHERE OrderID IN (SELECT OrderID FROM OrderDetails WHERE ProductID = 1)

SELECT * FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders WHERE OrderID = 1)

SELECT * FROM OrderDetails
WHERE OrderID IN (SELECT OrderID FROM Orders WHERE CustomerID = 1)
AND ProductID IN (SELECT ProductID FROM Products WHERE SupplierID = 1)

SELECT * FROM Products
WHERE ProductID IN (SELECT ProductID FROM OrderDetails WHERE OrderID = 1)
AND SupplierID IN (SELECT SupplierID FROM Suppliers WHERE Country = 'USA')

SELECT * FROM Suppliers
WHERE SupplierID IN (SELECT SupplierID FROM Products WHERE ProductID = 1)
AND Country = 'USA'

SELECT * FROM Orders
WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'USA')

SELECT * FROM OrderDetails
WHERE OrderID IN (SELECT OrderID FROM Orders WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'USA'))

SELECT * FROM Products
WHERE ProductID IN (SELECT ProductID FROM OrderDetails WHERE OrderID IN (SELECT OrderID FROM Orders WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'USA')))

SELECT * FROM Suppliers
WHERE SupplierID IN (SELECT SupplierID FROM Products WHERE ProductID IN (SELECT ProductID FROM OrderDetails WHERE OrderID IN (SELECT OrderID FROM Orders WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'USA'))))