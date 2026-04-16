-- 1. Table Structure (Schema) Create Karein
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    City VARCHAR(100),
    TotalAmount DECIMAL(10, 2)
);
-- 2. Sample Data Insert Karein (Testing ke liye)
INSERT INTO Orders (OrderID, OrderDate, City, TotalAmount) VALUES
(101, '2026-04-01', 'Karachi', 5000),
(102, '2026-04-01', 'Lahore', 3500),
(103, '2026-04-02', 'Karachi', 2500),
(104, '2026-04-02', 'Islamabad', 8000),
(105, '2026-04-03', 'Lahore', 1200),
(106, '2026-04-03', 'Faisalabad', 4500),
(107, '2026-04-04', 'Karachi', 10000);
SELECT * FROM Orders;
-- Isme hum 500,000 rows ko group karke sirf City aur Revenue dikhayenge
SELECT 
    City, 
    SUM(TotalAmount) AS TotalRevenue
FROM 
    Orders
GROUP BY 
    City
ORDER BY 
    TotalRevenue DESC;