USE btvn05;

CREATE TABLE Products(
`ProductID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
`ProductName` VARCHAR(100) NOT NULL,
`Category` VARCHAR(50),
`Price` DECIMAL(10,2) CHECK (Price >= 0),
`StockQuantity` INT UNSIGNED
);

CREATE TABLE Orders(
`OrderID`INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
`OrderDate` DATE NOT NULL ,
`ProductID`INT UNSIGNED NOT NULL,
FOREIGN KEY (ProductID) REFERENCES Products (ProductID),
`Quantity` INT UNSIGNED NOT NULL,
 `TotalAmount` DECIMAL(10,2) CHECK (TotalAmount >= 0)
);

INSERT INTO Products (ProductName,Category,Price,StockQuantity)
VALUES
('áo len', 'thời trang', 250000, 50 ),
('kẹo dừa', 'ăn vặt', 50000, 10),
('mũ lưỡi trai', 'phụ kiện', 100000, 5);

INSERT INTO Orders (OrderDate,ProductID,Quantity,TotalAmount)
VALUES
('2025-12-17', 1, 3, 750000),
('2025-12-18', 2, 10, 500000);

SELECT 
p.ProductName,
p.StockQuantity - IFNULL(SUM(o.Quantity),0) AS RemainingQuantity
FROM Products p
LEFT JOIN Orders o ON p.ProductID = o.ProductID
GROUP BY p.ProductID, p.ProductName, p.StockQuantity;

SELECT o.*,
p.ProductName,
p.StockQuantity 
 FROM Orders o
 JOIN Products p ON o.ProductID = p.ProductID;
