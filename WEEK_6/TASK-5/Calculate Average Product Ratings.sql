
-- WEEK 6: PRODUCT REVIEW AND RATING MANAGEMENT SYSTEM
-- TASK 5: CALCULATE AVERAGE PRODUCT RATINGS

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- STEP 2: CALCULATE AVERAGE RATING FOR EACH PRODUCT
SELECT
    P.Product_ID,
    P.Product_Name,
    AVG(R.Rating) AS Average_Rating
FROM Product P
INNER JOIN Review R
ON P.Product_ID = R.Product_ID
GROUP BY P.Product_ID, P.Product_Name;

-- STEP 3: COUNT NUMBER OF REVIEWS PER PRODUCT
SELECT
    P.Product_ID,
    P.Product_Name,
    COUNT(R.Review_ID) AS Total_Reviews
FROM Product P
INNER JOIN Review R
ON P.Product_ID = R.Product_ID
GROUP BY P.Product_ID, P.Product_Name;

-- STEP 4: FIND HIGHEST-RATED PRODUCTS
SELECT
    P.Product_ID,
    P.Product_Name,
    AVG(R.Rating) AS Average_Rating
FROM Product P
INNER JOIN Review R
ON P.Product_ID = R.Product_ID
GROUP BY P.Product_ID, P.Product_Name
HAVING AVG(R.Rating) = (
    SELECT MAX(Average_Rating)
    FROM (
        SELECT AVG(Rating) AS Average_Rating
        FROM Review
        GROUP BY Product_ID
    ) AS Rating_Summary
);

-- STEP 5: IDENTIFY PRODUCTS WITH AVERAGE RATING ABOVE 4
SELECT
    P.Product_ID,
    P.Product_Name,
    AVG(R.Rating) AS Average_Rating
FROM Product P
INNER JOIN Review R
ON P.Product_ID = R.Product_ID
GROUP BY P.Product_ID, P.Product_Name
HAVING AVG(R.Rating) > 4;
