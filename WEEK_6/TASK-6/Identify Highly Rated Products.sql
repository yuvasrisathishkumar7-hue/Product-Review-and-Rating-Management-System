-- WEEK 6: PRODUCT REVIEW AND RATING MANAGEMENT SYSTEM
-- TASK 6: IDENTIFY HIGHLY RATED PRODUCTS

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- STEP 2: DISPLAY HIGHLY RATED PRODUCTS
SELECT
    P.Product_ID,
    P.Product_Name,
    ROUND(AVG(R.Rating), 2) AS Average_Rating,
    COUNT(R.Review_ID) AS Total_Reviews
FROM Product P
INNER JOIN Review R ON P.Product_ID = R.Product_ID
GROUP BY P.Product_ID, P.Product_Name
HAVING AVG(R.Rating) >= 4
ORDER BY Average_Rating DESC;

-- STEP 3: FIND MOST REVIEWED PRODUCTS
SELECT
    P.Product_ID,
    P.Product_Name,
    COUNT(R.Review_ID) AS Total_Reviews
FROM Product P
INNER JOIN Review R ON P.Product_ID = R.Product_ID
GROUP BY P.Product_ID, P.Product_Name
ORDER BY Total_Reviews DESC;

-- STEP 4: IDENTIFY PRODUCTS REQUIRING IMPROVEMENT
SELECT
    P.Product_ID,
    P.Product_Name,
    ROUND(AVG(R.Rating), 2) AS Average_Rating,
    COUNT(R.Review_ID) AS Total_Reviews
FROM Product P
INNER JOIN Review R ON P.Product_ID = R.Product_ID
GROUP BY P.Product_ID, P.Product_Name
HAVING AVG(R.Rating) < 4
ORDER BY Average_Rating ASC;

-- STEP 5: GENERATE RATING DISTRIBUTION REPORT
SELECT
    Rating,
    COUNT(Review_ID) AS Total_Reviews
FROM Review
GROUP BY Rating
ORDER BY Rating DESC;

-- STEP 6: COUNT FIVE-STAR REVIEWS
SELECT COUNT(*) AS Five_Star_Reviews
FROM Review
WHERE Rating = 5;

-- STEP 7: COUNT FOUR-STAR REVIEWS
SELECT COUNT(*) AS Four_Star_Reviews
FROM Review
WHERE Rating = 4;

-- STEP 8: COUNT LOW-RATED PRODUCTS
SELECT COUNT(*) AS Low_Rated_Products
FROM (
    SELECT Product_ID
    FROM Review
    GROUP BY Product_ID
    HAVING AVG(Rating) < 4
) AS Low_Rating_Summary;