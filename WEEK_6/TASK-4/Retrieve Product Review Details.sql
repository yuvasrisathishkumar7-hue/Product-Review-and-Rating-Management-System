
-- WEEK 6: PRODUCT REVIEW AND RATING MANAGEMENT SYSTEM
-- TASK 4: RETRIEVE PRODUCT REVIEW DETAILS

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- STEP 2: DISPLAY ALL REVIEWS FOR A PRODUCT
SELECT
    P.Product_Name,
    R.Rating,
    R.Review_Text,
    R.Review_Date
FROM Product P
INNER JOIN Review R
ON P.Product_ID = R.Product_ID;

-- STEP 3: DISPLAY CUSTOMER NAME WITH THEIR REVIEWS
SELECT
    C.Customer_Name,
    P.Product_Name,
    R.Rating,
    R.Review_Text,
    R.Review_Date
FROM Customer C
INNER JOIN Review R
ON C.Customer_ID = R.Customer_ID
INNER JOIN Product P
ON R.Product_ID = P.Product_ID;

-- STEP 4: FIND PRODUCTS HAVING MAXIMUM REVIEWS
SELECT
    P.Product_ID,
    P.Product_Name,
    COUNT(R.Review_ID) AS Total_Reviews
FROM Product P
INNER JOIN Review R
ON P.Product_ID = R.Product_ID
GROUP BY P.Product_ID, P.Product_Name
HAVING COUNT(R.Review_ID) = (
    SELECT MAX(Review_Count)
    FROM (
        SELECT COUNT(*) AS Review_Count
        FROM Review
        GROUP BY Product_ID
    ) AS Review_Summary
);

-- STEP 5: DISPLAY RECENT CUSTOMER FEEDBACK
SELECT
    C.Customer_Name,
    P.Product_Name,
    R.Rating,
    R.Review_Text,
    R.Review_Date
FROM Review R
INNER JOIN Customer C
ON R.Customer_ID = C.Customer_ID
INNER JOIN Product P
ON R.Product_ID = P.Product_ID
ORDER BY R.Review_Date DESC;

-- STEP 6: RETRIEVE REVIEWS WITH RATINGS ABOVE 4
SELECT
    P.Product_Name,
    C.Customer_Name,
    R.Rating,
    R.Review_Text
FROM Review R
INNER JOIN Product P
ON R.Product_ID = P.Product_ID
INNER JOIN Customer C
ON R.Customer_ID = C.Customer_ID
WHERE R.Rating > 4;
