
-- WEEK 6: PRODUCT REVIEW AND RATING MANAGEMENT SYSTEM
-- TASK 2: ESTABLISH RELATIONSHIPS

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- STEP 2: VERIFY CUSTOMER AND REVIEW RELATIONSHIP
SELECT
    C.Customer_ID,
    C.Customer_Name,
    R.Review_ID,
    R.Rating,
    R.Review_Text
FROM Customer C
INNER JOIN Review R
ON C.Customer_ID = R.Customer_ID;

-- STEP 3: VERIFY PRODUCT AND REVIEW RELATIONSHIP
SELECT
    P.Product_ID,
    P.Product_Name,
    R.Review_ID,
    R.Rating,
    R.Review_Text
FROM Product P
INNER JOIN Review R
ON P.Product_ID = R.Product_ID;

-- STEP 4: DISPLAY ALL REVIEW RELATIONSHIPS
SELECT
    C.Customer_Name,
    P.Product_Name,
    R.Review_ID,
    R.Rating,
    R.Review_Text,
    R.Review_Date
FROM Review R
INNER JOIN Customer C
ON R.Customer_ID = C.Customer_ID
INNER JOIN Product P
ON R.Product_ID = P.Product_ID;

-- STEP 5: VERIFY FOREIGN KEY CONSTRAINTS
SHOW CREATE TABLE Review;
