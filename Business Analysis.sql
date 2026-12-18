
use swiggy_project;

desc restaurant;

-- 1. Total restaurants across cities
Select City, Count(id) Total_restaurants from restaurant group by city;

-- 2. Top 10 highest-rated restaurants
Select id, Rname,Rating from restaurant ORDER BY Rating desc limit 10;

-- 3. Average rating by city
Select City,avg(rating) Avg_Rating from restaurant group by city;

-- 4. Most expensive restaurants
Select Id, Rname Expensive_Restaurants from restaurant where price is not null ORDER BY Price DESC limit 10 ;

-- 5. Average restaurant price by city
Select City, ROUND(Avg(Price),2) Avg_Price from restaurant GROUP BY City;

-- 6. Fastest and slowest deliveries
Select MAX(Delivery_Time) Max_DeliveryTime,
MIN(Delivery_Time) Min_DeliveryTime FROM restaurant where Delivery_Time IS NOT NULL;

-- 7. Most popular food categories
SELECT
    Food_Type,
    COUNT(Id) AS Total_Restaurants,
    SUM(Reviews) AS Total_Reviews
FROM Restaurant
WHERE Food_Type IS NOT NULL
GROUP BY Food_Type
ORDER BY Total_Reviews DESC
LIMIT 10;

-- 8. Restaurants with high ratings and reviews
SELECT
    Id, RName, City, Rating, Reviews
FROM Restaurant
WHERE Rating >= 4
  AND Reviews >= 100
ORDER BY Rating DESC, Reviews DESC;

-- 9.City-wise delivery performance
Select City, avg(Delivery_Time) Delivery_Time, 
Min(Delivery_Time) As Min_Time,
Max(Delivery_Time) As Max_Time from restaurant
 group by City ORDER BY avg(Delivery_Time) Desc Limit 10;


Select max(Price), min(price), avg(price) from restaurant;

-- 10.Best value-for-money restaurants
Select ID,RName Best_Value_Restraunts, City, Price, Rating,Reviews  from restaurant where Rating> 4 and Reviews >50 and Price BETWEEN 340 and 1000
ORDER BY Rating DESC, Reviews DESC, Price ASC;


-- 11. Which areas have the highest concentration of restaurants?
Select Area, Count(ID) No_of_Restaurants from restaurant group by Area order By No_of_Restaurants DESC; 

-- 12. What percentage of total restaurants does each city contribute?
SELECT City,Count(Id) Total_City_Restaurants, Round((Count(Id)/(Select count(ID) from restaurant) )*100,2)
 City_wise_Restaurant from restaurant group by City ORDER BY City_wise_Restaurant DESC; 

-- 13. Which food type combinations have the highest average customer ratings?
Select Food_Type, round(avg(Rating),2) Avg_Ratings from restaurant group by Food_Type ORDER BY Avg_Ratings DESC LIMIT 10;

-- 14. Which food category is most popular in each city based on total reviews?
WITH Food_Ranking AS
(
    SELECT
        City,
        Food_Type,
        SUM(Reviews) AS Total_Reviews,
        DENSE_RANK() OVER(
            PARTITION BY City
            ORDER BY SUM(Reviews) DESC
        ) AS Food_Rank
    FROM restaurant
    GROUP BY City, Food_Type
)
SELECT *
FROM Food_Ranking
WHERE Food_Rank = 1;

-- 15. Which restaurants have the highest number of customer reviews?
Select ID, Rname, Reviews Customer_Reviews from restaurant ORDER BY Customer_Reviews DESC LIMIT 10; 

-- 16. Which restaurants have low ratings despite receiving a high number of reviews?
select avg(Reviews),min(Reviews),max(Reviews) from restaurant;
SELECT ID, RNAME, RATING, REVIEWS from restaurant where RATING < 3.5 and REVIEWS > 141;

-- 17. How many restaurants fall into Budget, Moderate and Premium price segments?
SELECT
    CASE
        WHEN Price > 0 AND Price <= 342 THEN 'Budget'
        WHEN Price <= 900 THEN 'Moderate'
        WHEN Price <= 1500 THEN 'Premium'
        ELSE 'Outside Range'
    END AS Price_Segment,
    COUNT(*) AS Total_Restaurants
FROM restaurant
WHERE Price IS NOT NULL
GROUP BY Price_Segment;


-- 18. Which food type have the highest average restaurant prices?
Select Food_Type, Round(AVG(Price),0) Avg_Price from restaurant group by Food_Type ORDER BY Avg_Price DESC limit 15;


-- 19. Which restaurants are priced above their respective city's average price?
Select r.ID, r.Rname, r.City ,r.Price from restaurant r where r.price > (select avg(price) from restaurant r2 where r2.City = r.City) ;

-- 20. Which restaurants have prices above the overall average restaurant price?
Select ID, RName, Round(Price,0) Price from restaurant where Price >(Select avg(Price) from restaurant) ORDER BY Price DESC limit 10;

-- 21. How do average restaurant ratings compare across different price segments?
SELECT
    CASE
        WHEN Price > 0 AND Price <= 342 THEN 'Budget'
        WHEN Price <= 900 THEN 'Moderate'
        WHEN Price <= 1500 THEN 'Premium'
        ELSE 'Outside Range'
    END AS Price_Segment,
    ROUND(AVG(Rating), 2) AS Avg_Rating,
    COUNT(*) AS Total_Restaurants
FROM restaurant
WHERE Price IS NOT NULL
GROUP BY Price_Segment
ORDER BY Avg_Rating DESC;


-- 22. How many restaurants fall into Fast, Moderate and Slow delivery categories?
SELECT
    CASE
        WHEN Delivery_Time >= 25 AND Delivery_Time <= 50 THEN 'Fast'
        WHEN Delivery_Time BETWEEN 51 AND 65 THEN 'Moderate'
        WHEN Delivery_Time BETWEEN 66 AND 100 THEN 'Slow'
        ELSE 'Not Relevant'
    END AS Delivery_Category,
    COUNT(*) AS Total_Restaurants
FROM restaurant
GROUP BY Delivery_Category;




-- 23. Which restaurants have delivery times above the overall average delivery time?
Select ID, RName, Delivery_Time from restaurant where Delivery_Time >(Select avg(Delivery_Time) from restaurant) ORDER BY Delivery_Time DESC limit 10;


-- 24. Which cities have the highest percentage of slow-delivery restaurants?
SELECT
    City,
    COUNT(*) AS Total_Restaurants,

    SUM(CASE
        WHEN Delivery_Time > 65 THEN 1
        ELSE 0
    END) AS Slow_Delivery_Restaurants,

    ROUND(
        SUM(CASE
            WHEN Delivery_Time > 65 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Slow_Delivery_Percentage
FROM restaurant
WHERE Delivery_Time IS NOT NULL
GROUP BY City
ORDER BY Slow_Delivery_Percentage DESC;



-- 25. Which restaurants offer both high ratings and faster-than-average delivery?
SELECT
    ID,
    RName,
    City,
    Rating,
    Delivery_Time
FROM restaurant
WHERE Rating > 3.5
AND Delivery_Time <
(
    SELECT AVG(Delivery_Time)
    FROM restaurant
);

-- 26. Find the top 3 highest-rated restaurants in each city.
With Restaurant_Ranking as (Select City,id, rname ,Rating, ROW_NUMBER() over(partition by City order by Rating Desc) City_Rank from restaurant)
SELECT *
FROM Restaurant_Ranking
WHERE City_Rank <= 3;


-- 27. Rank restaurants within each city based on their total customer reviews.
Select City,Id, Rname ,Reviews, Rank() over(partition by City order by Reviews Desc) as Review_Rank from restaurant ;



-- 28. Find the highest-rated restaurant in each food type.
With rated_ranking as (Select ID, Food_Type, Rating, Rname ,DENSE_RANK() OVER(PARTITION BY Food_Type Order by Rating DESC) as Rated_Rank  FROM restaurant where Food_Type is not null)
Select * from rated_ranking where rated_rank = 1 and Rating IS NOT NULL;

-- 29. How much does each restaurant's rating differ from its city's average rating?
Select ID, RNAME, CITY,RATING, ROUND(AVG(RATING) OVER(partition by City),2) as City_avg_Rating,
    ROUND(Rating - AVG(Rating) OVER(PARTITION BY City), 2) AS Rating_Difference
from restaurant WHERE RATING IS NOT NULL;


-- 30. Which restaurants offer prices below their food type's average while maintaining above-average ratings?

WITH CTE AS
(
    SELECT FOOD_TYPE,
           AVG(PRICE) AS AVG_PRICE,
           AVG(RATING) AS AVG_RATING
    FROM restaurant
    WHERE FOOD_TYPE IS NOT NULL
    GROUP BY FOOD_TYPE
)

SELECT R.ID,
       R.RNAME,
       R.FOOD_TYPE,
       R.PRICE,
       C.AVG_PRICE,
       R.RATING,
       C.AVG_RATING
FROM restaurant R
JOIN CTE C
ON R.FOOD_TYPE = C.FOOD_TYPE
WHERE R.PRICE < C.AVG_PRICE
AND R.RATING > C.AVG_RATING;


