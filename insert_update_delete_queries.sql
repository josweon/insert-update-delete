SELECT * FROM products;

-- 1. Add a new supplier.
INSERT INTO suppliers (CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage)
VALUES ('Wawa',
        'John Wick',
        'Director of Logistics',
        'Wawa Ave 123',
        'Cancun',
        'Yucatan',
        '10022',
        'Mexico',
        '(111) 222-3333',
        '(111) 222-3332',
        'www.wawa.com');

-- 2. Add a new product provided by that supplier.
INSERT INTO products
VALUES (ProductID,
        'Wawa blast',
        30,
        1,
        '20oz Chug Jug',
        5.99,
        6,
        6,
        7,
        0);

-- 3. List all products and their suppliers.
SELECT ProductName, CompanyName AS SupplierName
FROM products JOIN suppliers ON products.SupplierID = suppliers.SupplierID;

-- 4. Raise the price of your new product by 15%.
UPDATE products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = 78;

-- 5. List the products and prices of all products from that supplier.
SELECT ProductName,UnitPrice
FROM products
WHERE SupplierID = (SELECT SupplierID FROM suppliers WHERE CompanyName = 'Wawa');

-- 6.  Delete the new product.
DELETE FROM products
WHERE ProductID = 78;

-- 7. Delete the new supplier.
DELETE FROM suppliers
WHERE SupplierID = 30;

-- 8. List all products.
SELECT * FROM products;

-- 9. List all suppliers.
SELECT * FROM suppliers;
