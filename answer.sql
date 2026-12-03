-- ============================================================================
-- Question 1: Achieving First Normal Form (1NF)
-- ============================================================================
-- Issue in ProductDetail:
-- The Products column holds comma-separated lists (multi-valued attributes),
-- violating First Normal Form (1NF) which requires atomic values in every cell.
--
-- Solution:
-- Create a normalized table where each row represents a single product per order,
-- using a composite primary key (OrderID, Product).

CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100),
    PRIMARY KEY (OrderID, Product)
);

INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
    (101, 'John Doe', 'Laptop'),
    (101, 'John Doe', 'Mouse'),
    (102, 'Jane Smith', 'Tablet'),
    (102, 'Jane Smith', 'Keyboard'),
    (102, 'Jane Smith', 'Mouse'),
    (103, 'Emily Clark', 'Phone');


-- ============================================================================
-- Question 2: Achieving Second Normal Form (2NF)
-- ============================================================================
-- Partial Dependency Identified:
-- In OrderDetails, the composite primary key is (OrderID, Product).
-- CustomerName depends only on OrderID (part of the composite key), not on the
-- full composite key (OrderID, Product).
--
-- Solution:
-- Decompose OrderDetails into two tables:
-- 1. Orders (OrderID PK, CustomerName)
-- 2. OrderItems (OrderID, Product composite PK, Quantity, with OrderID FK -> Orders)

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Orders (OrderID, CustomerName)
VALUES
    (101, 'John Doe'),
    (102, 'Jane Smith'),
    (103, 'Emily Clark');

INSERT INTO OrderItems (OrderID, Product, Quantity)
VALUES
    (101, 'Laptop', 2),
    (101, 'Mouse', 1),
    (102, 'Tablet', 3),
    (102, 'Keyboard', 1),
    (102, 'Mouse', 2),
    (103, 'Phone', 1);
