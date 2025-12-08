create schema swiggy_analysis;
use swiggy_analysis;
CREATE TABLE swiggy_dishes (
    dish_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(50) NOT NULL,
    dish_name VARCHAR(200) NOT NULL,
    category VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    location VARCHAR(50),
    price INT CHECK (price >= 0),
    rating FLOAT CHECK (rating BETWEEN 0 AND 5),
    rating_count INT CHECK (rating_count >= 0),
    delivery_time int
);
select * from swiggy_analysis.swiggy_dishes;
desc swiggy_analysis.swiggy_dishes;
-- 1Q. List all details of dishes served in the city of Hyderabad.
select * from swiggy_analysis.swiggy_dishes where city = 'hyderabad';
-- 2Q. Find the dish_name, price and restaurant_name of all dishes that belong to the category Biryani and have a rating above 4.
select dish_name, price,restaurant_name,rating
from swiggy_analysis.swiggy_dishes where rating > 4 order by rating desc;
-- 3Q. List all dishes where the dish_name contains the word chicken and the price is greater than 200.
select * from swiggy_analysis.swiggy_dishes
where price > 200 order by price desc;
-- 4Q. Restaurants that serve Chinese cuisine and deliver in under 30 minutes
SELECT restaurant_name, city, dish_name
FROM swiggy_analysis.swiggy_dishes
WHERE category LIKE '%Chinese%'
AND delivery_time < 30;
-- 5Q. Dishes in Bengaluru with rating_count > 500
SELECT *
FROM swiggy_analysis.swiggy_dishes
WHERE city = 'Bengaluru'
AND rating_count > 500;
-- 6Q. Dishes priced below 150 in Snacks or Fast Food
SELECT *
FROM swiggy_analysis.swiggy_dishes
WHERE price < 150
  AND (category LIKE '%Snacks%' OR category LIKE '%Fast Food%');
-- 7Q. Dishes in Mumbai with rating < overall average rating
SELECT *
FROM swiggy_analysis.swiggy_dishes
WHERE city = 'Mumbai'
  AND rating < (SELECT AVG(rating) FROM swiggy_analysis.swiggy_dishes);
-- 8Q. Dishes from restaurants located in the same city as restaurants that serve Biryani
SELECT *
FROM swiggy_analysis.swiggy_dishes
WHERE city IN (
    SELECT DISTINCT city
    FROM swiggy_analysis.swiggy_dishes
    WHERE category LIKE '%Biryani%'
);
-- 9Q. Dishes in Delhi priced between 250 and 500 with rating > 3.5
SELECT *
FROM swiggy_analysis.swiggy_dishes
WHERE city = 'Delhi'
  AND price BETWEEN 250 AND 500
  AND rating > 3.5;
  -- 10Q. Restaurants that serve veg AND non-veg items
  SELECT DISTINCT restaurant_name
FROM swiggy_analysis.swiggy_dishes
WHERE restaurant_name IN (
    SELECT restaurant_name
    FROM swiggy_analysis.swiggy_dishes
    WHERE category LIKE '%Veg%'
)
AND restaurant_name IN (
    SELECT restaurant_name
    FROM swiggy_analysis.swiggy_dishes
    WHERE category LIKE '%Non%'
);
-- 11Q. Count how many dishes each restaurant has, only if the restaurant has more than 3 dishes
SELECT 
    restaurant_name,
    COUNT(dish_id) AS dish_count
FROM swiggy_analysis.swiggy_dishes
GROUP BY restaurant_name
HAVING COUNT(dish_id) > 3;
-- 12Q. Average dish rating for restaurants in a specific city
SELECT
    restaurant_name,
    city,
    AVG(rating) AS avg_rating
FROM swiggy_analysis.swiggy_dishes
WHERE city = 'hyderbad'
GROUP BY restaurant_name, city
HAVING AVG(rating) < 4;
-- 13Q.  Count of unique dishes per restaurant, only if count between 5 and 10
SELECT
    restaurant_name,
    COUNT(dish_id) AS total_dishes
FROM swiggy_analysis.swiggy_dishes
GROUP BY restaurant_name
HAVING COUNT(dish_id) BETWEEN 5 AND 10;
-- 14Q. Average rating per city, only include cities with avg rating > 2 and city not starting with 'C'
SELECT
    city,
    AVG(rating) AS avg_city_rating
FROM swiggy_analysis.swiggy_dishes
GROUP BY city
HAVING AVG(rating) > 2
   AND city NOT LIKE 'C%';
-- 15Q. Categorise dishes as Budget, Midrange or Premium based on price.
SELECT
    dish_name,
    restaurant_name,
    price,
    CASE 
        WHEN price < 150 THEN 'Budget'
        WHEN price BETWEEN 150 AND 300 THEN 'Midrange'
        ELSE 'Premium'
    END AS price_tier
FROM swiggy_analysis.swiggy_dishes;
-- 16Q. Classify rating_count as Low, Moderate or High engagement.
SELECT
    restaurant_name,
    dish_name,
    rating_count,
    CASE
        WHEN rating_count < 100 THEN 'Low'
        WHEN rating_count BETWEEN 100 AND 500 THEN 'Moderate'
        ELSE 'High'
    END AS engagement_level
FROM swiggy_analysis.swiggy_dishes;
-- 17Q. Label dishes that are priced above their category average.
SELECT
    dish_name,
    category,
    price,
    CASE 
        WHEN price > (
            SELECT AVG(price)
            FROM swiggy_analysis.swiggy_dishes d2
            WHERE d2.category = d1.category
        ) THEN 'Above Avg'
        ELSE 'At or Below Avg'
    END AS price_vs_category
FROM swiggy_analysis.swiggy_dishes d1;
-- 18Q. Dishes priced above their category average (CTE)
WITH category_avg AS (
    SELECT 
        category,
        AVG(price) AS avg_price
    FROM swiggy_analysis.swiggy_dishes
    GROUP BY category
)
SELECT 
    r.dish_name,
    r.category,
    r.price,
    c.avg_price
FROM swiggy_analysis.swiggy_dishes r
JOIN category_avg c
ON r.category = c.category
WHERE r.price > c.avg_price;
-- 19Q. Rank dishes by price inside each restaurant (ROW_NUMBER)
SELECT
    restaurant_name,
    dish_name,
    price,
    ROW_NUMBER() OVER (
        PARTITION BY restaurant_name
        ORDER BY price DESC
    ) AS price_rank
FROM swiggy_analysis.swiggy_dishes;

-- 20Q. Running total of rating_count within each category
SELECT
    category,
    dish_name,
    price,
    rating_count,
    SUM(rating_count) OVER (
        PARTITION BY category
        ORDER BY price
    ) AS running_rating_total
FROM swiggy_analysis.swiggy_dishes;
-- 21Q. Top 10 percent highest priced dishes within their city (NTILE)
WITH buckets AS (
    SELECT
        city,
        dish_name,
        price,
        NTILE(10) OVER (
            PARTITION BY city
            ORDER BY price DESC
        ) AS price_bucket
    FROM swiggy_analysis.swiggy_dishes
)
SELECT *
FROM buckets
WHERE price_bucket = 1;
-- 22Q. Count how many dishes each restaurant offers, only show restaurants with more than 5 dishes.
SELECT 
    restaurant_name,
    COUNT(dish_id) AS total_dishes
FROM swiggy_analysis.swiggy_dishes
GROUP BY restaurant_name
HAVING COUNT(dish_id) > 5;
-- 23Q.  List cities where the average dish price is lower than 150.
SELECT 
    city,
    AVG(price) AS avg_price
FROM swiggy_analysis.swiggy_dishes
GROUP BY city
HAVING AVG(price) < 150;
-- 24Q. List cities where the total number of ratings (sum of rating_count) is greater than 10000.
SELECT 
    city,
    SUM(rating_count) AS total_ratings
FROM swiggy_analysis.swiggy_dishes
GROUP BY city
HAVING SUM(rating_count) > 10000;
-- 25Q. Create a view that shows all dishes priced above their category average.
CREATE VIEW high_priced_dishes AS
SELECT 
    r.* 
FROM swiggy_analysis.swiggy_dishes r
JOIN (
    SELECT category, AVG(price) AS avg_price
    FROM swiggy_analysis.swiggy_dishes
    GROUP BY category
) c
ON r.category = c.category
WHERE r.price > c.avg_price;
-- 26Q. Create a view that shows each dish along with its rank based on rating within its category.
CREATE VIEW category_rating_rank AS
SELECT
    category,
    dish_name,
    rating,
    DENSE_RANK() OVER (
        PARTITION BY category ORDER BY rating DESC
    ) AS rating_rank
FROM swiggy_analysis.swiggy_dishes;
-- 27Q. Create a view that contains all dishes with delivery_time under 30 minutes.
CREATE VIEW fast_delivery AS
SELECT *
FROM swiggy_analysis.swiggy_dishes
WHERE delivery_time < 30;
-- 28Q. Create a view that displays only dishes with rating_count above 1000.
SELECT 
    city,
    SUM(rating_count) AS total_ratings
FROM swiggy_analysis.swiggy_dishes
GROUP BY city
HAVING SUM(rating_count) > 10000;
-- 29Q. Create a view showing the top-rated dish for every restaurant.
CREATE VIEW top_rated_dish AS
SELECT restaurant_name, dish_name, rating
FROM (
    SELECT 
        restaurant_name,
        dish_name,
        rating,
        ROW_NUMBER() OVER (
            PARTITION BY restaurant_name ORDER BY rating DESC
        ) AS rn
    FROM swiggy_analysis.swiggy_dishes
) x
WHERE rn = 1;
-- 30Q. Stored Procedure: Get top rated dishes in a city
DELIMITER $$

CREATE PROCEDURE TopRatedDishesByCity(IN p_city VARCHAR(100))
BEGIN
    SELECT 
        dish_name,
        restaurant_name,
        rating
    FROM swiggy_analysis.swiggy_dishes
    WHERE city = p_city
    ORDER BY rating DESC
    LIMIT 10;
END $$
DELIMITER ;
CALL TopRatedDishesByCity('Delhi');

-- 31Q. Show all dishes that take more than 40 minutes to deliver.
SELECT city, AVG(delivery_time) AS avg_delivery_time
FROM swiggy_dishes
GROUP BY city;
-- 32Q. Find the average delivery time for each city.
SELECT city, AVG(delivery_time) AS avg_delivery_time
FROM swiggy_dishes
GROUP BY city;
-- 33Q. List restaurants whose average delivery_time is below 25 minutes.
SELECT restaurant_name, AVG(delivery_time) AS avg_delivery
FROM swiggy_dishes
GROUP BY restaurant_name
HAVING AVG(delivery_time) < 25;
-- 34Q. Show dishes that have a delivery_time faster than the city average delivery_time.
SELECT dish_id, restaurant_name, dish_name, city, delivery_time
FROM swiggy_dishes sd
WHERE delivery_time < (
    SELECT AVG(delivery_time)
    FROM swiggy_dishes
    WHERE city = sd.city
);
-- 35Q. For each restaurant, find the dish with the fastest delivery time.
SELECT *
FROM (
    SELECT 
        restaurant_name,
        dish_name,
        delivery_time,
        ROW_NUMBER() OVER (PARTITION BY restaurant_name ORDER BY delivery_time ASC) AS rn
    FROM swiggy_dishes
) x
WHERE rn = 1;
-- 36Q. Show dishes delivered within 20 minutes that have a rating above 4.
SELECT dish_id, restaurant_name, dish_name, delivery_time, rating
FROM swiggy_dishes
WHERE delivery_time <= 20
  AND rating > 4;

























