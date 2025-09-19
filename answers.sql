SELECT 101 AS OrderID, 'John Doe' AS CustomerName, 'Laptop' AS Product
UNION ALL
SELECT 101, 'John Doe', 'Mouse'
UNION ALL
SELECT 102, 'Jane Smith', 'Tablet'
UNION ALL
SELECT 102, 'Jane Smith', 'Keyboard'
UNION ALL
SELECT 102, 'Jane Smith', 'Mouse'
UNION ALL
SELECT 103, 'Emily Clark', 'Phone';


-- Table 1: Orders (eliminates partial dependency on CustomerName)
-- This table is in 2NF because the only non-key attribute, CustomerName, depends solely on the primary key, OrderID.
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(255)
);

INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT OrderID, CustomerName
FROM OrderDetails;

-- Table 2: OrderLineItems (holds product and quantity details)
-- This table is in 2NF because Quantity fully depends on the composite primary key (OrderID, Product).
CREATE TABLE OrderLineItems (
    OrderID INT,
    Product VARCHAR(255),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO OrderLineItems (OrderID, Product, Quantity)
SELECT OrderID, Product, Quantity
FROM OrderDetails;

-- Query to view the transformed tables
-- The transformed database now consists of the 'Orders' and 'OrderLineItems' tables.
-- You can view the contents of the new tables with the following queries:
-- SELECT * FROM Orders;
-- SELECT * FROM OrderLineItems;
