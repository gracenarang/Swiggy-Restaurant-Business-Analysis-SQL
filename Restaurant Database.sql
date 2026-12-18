-- Database creation
CREATE DATABASE Swiggy_Project;

USE Swiggy_Project;

CREATE TABLE Restaurant (
    Id INT PRIMARY KEY,
    Area VARCHAR(100),
    City VARCHAR(50),
    RName VARCHAR(200),
    Price DECIMAL(10,2),
    Rating DECIMAL(3,1),
    Reviews INT,
    Food_Type TEXT,
    Address VARCHAR(255),
    Delivery_Time INT
);
-- duplicate records check
SELECT *
FROM Restaurant
GROUP BY Id, Area, City, RName, Price,
         Rating, Reviews, Food_Type,
         Address, Delivery_Time
HAVING COUNT(*) > 1;
-- Duplicate IDs
SELECT Id, COUNT(*) AS Duplicate_Count
FROM Restaurant
GROUP BY Id
HAVING COUNT(*) > 1;

-- No of missing records
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Area IS NULL) AS Missing_Area,
    SUM(City IS NULL) AS Missing_City,
    SUM(RName IS NULL) AS Missing_RName,
    SUM(Price IS NULL) AS Missing_Price,
    SUM(Rating IS NULL) AS Missing_Rating,
    SUM(Reviews IS NULL) AS Missing_Reviews,
    SUM(Food_Type IS NULL) AS Missing_Food_Type,
    SUM(Address IS NULL) AS Missing_Address,
    SUM(Delivery_Time IS NULL) AS Missing_Delivery_Time
FROM Restaurant;

-- Invalid Ratings CHECK 
SELECT *
FROM Restaurant
WHERE Rating < 1 OR Rating > 5;

-- Price Anomalies
SELECT *
FROM Restaurant
WHERE Price <= 0 OR Price > 5000;

-- Delivery ANOMALIES
SELECT *
FROM Restaurant
WHERE Delivery_Time <= 0
   OR Delivery_Time > 180;

SELECT *
FROM Restaurant
WHERE Reviews < 0;

SELECT City, COUNT(*) AS Restaurant_Count
FROM Restaurant
GROUP BY City
ORDER BY City;

SELECT *
FROM Restaurant
WHERE TRIM(Area) = ''
   OR TRIM(City) = ''
   OR TRIM(RName) = ''
   OR TRIM(Food_Type) = ''
   OR TRIM(Address) = '';






