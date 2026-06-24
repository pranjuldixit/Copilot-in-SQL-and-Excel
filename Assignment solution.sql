
/* SSMS Assignment Script */

/* Question 1 */
CREATE DATABASE CopilotAssignment;
GO

USE CopilotAssignment;
GO

CREATE TABLE SalesData (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    City VARCHAR(50),
    PurchaseAmount DECIMAL(10,2),
    PurchaseDate DATE
);
GO

/* Sample Data Generation */
INSERT INTO SalesData (Name, Age, City, PurchaseAmount, PurchaseDate)
SELECT TOP 10000
    CONCAT('Customer', ROW_NUMBER() OVER (ORDER BY (SELECT NULL))),
    18 + ABS(CHECKSUM(NEWID())) % 50,
    CHOOSE(ABS(CHECKSUM(NEWID())) % 5 + 1,'Delhi','Mumbai','Pune','Bangalore','Chennai'),
    CAST((RAND(CHECKSUM(NEWID())) * 10000) AS DECIMAL(10,2)),
    DATEADD(DAY,-ABS(CHECKSUM(NEWID())) % 365,GETDATE())
FROM sys.objects a
CROSS JOIN sys.objects b;
GO

/* Question 2A */
SELECT City, SUM(PurchaseAmount) AS TotalSales
FROM SalesData
GROUP BY City
ORDER BY TotalSales DESC;
GO

/* Question 2B */
SELECT TOP 5 City, SUM(PurchaseAmount) AS Revenue
FROM SalesData
GROUP BY City
ORDER BY Revenue DESC;
GO

/* Question 3 */
SELECT *
FROM SalesData
WHERE PurchaseAmount >
(SELECT AVG(PurchaseAmount) FROM SalesData);
GO
