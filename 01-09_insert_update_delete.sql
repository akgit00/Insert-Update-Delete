#1. Add a new supplier.
INSERT INTO Suppliers (
	SupplierID,
    CompanyName,
    ContactName,
    ContactTitle,
    Address,
    City,
    Region,
    PostalCode,
    Country,
    Phone,
    Fax,
    HomePage
)
VALUES (
	'1234',
    'New Supplier Co.',
    'John Doe',
    'Sales Manager',
    '123 Market Street',
    'New York City',
    'New York',
    '07450',
    'USA',
    '555-1234',
    '123-456-7890',
    'johndoe.com'
);


#2. Add a new product provided by that supplier.
INSERT INTO Products
    (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES
    ('Alpine Berry Jam', 1234, 2, '12 - 8 oz jars', 14.50, 50, 0, 10, 0);
    
    
#3. List all products and their suppliers.
SELECT 
    p.ProductID,
    p.ProductName,
    s.CompanyName AS SupplierName
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
ORDER BY p.ProductName;


#4. Raise the price of your new product by 15%.
UPDATE Products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductName = 'Alpine Berry Jam';


#5. List the products and prices of all products from that supplier.
SELECT ProductName, UnitPrice
FROM Products
WHERE SupplierID = 1234
ORDER BY ProductName;


#6. Delete the new product.
DELETE FROM Products
WHERE ProductName = 'Alpine Berry Jam';


#7. Delete the new supplier.
DELETE FROM Suppliers
WHERE SupplierID = 1234;


#8. List all products.
SELECT * FROM Products
ORDER BY ProductName;


#9. List all suppliers.
SELECT * FROM Suppliers
ORDER BY CompanyName;

