
-- Create Customers table
CREATE TABLE Customers (
    id NUMBER,
    name VARCHAR2(255)
);

-- Create Orders table
CREATE TABLE Orders (
    id NUMBER,
    customerId NUMBER
);

-- Insert records into Customers
INSERT INTO Customers (id, name) VALUES (1, 'Joe');
INSERT INTO Customers (id, name) VALUES (2, 'Henry');
INSERT INTO Customers (id, name) VALUES (3, 'Sam');
INSERT INTO Customers (id, name) VALUES (4, 'Max');

-- Insert records into Orders
INSERT INTO Orders (id, customerId) VALUES (1, 3);
INSERT INTO Orders (id, customerId) VALUES (2, 1);

-- Save changes
COMMIT;

-- Verify Customers
SELECT * FROM Customers;

-- Verify Orders
SELECT * FROM Orders;

-- Solutions

-- Left Join 

SELECT C.NAME AS CUSTOMERS
FROM CUSTOMERS C
  
LEFT JOIN ORDERS O
ON C.ID = O.CUSTOMERID
  
WHERE O.CUSTOMERID IS NULL;


-- Not in With Sub Query

SELECT NAME AS CUSTOMERS
FROM CUSTOMERS
  
WHERE ID NOT IN (
SELECT CUSTOMERID
FROM ORDERS);
