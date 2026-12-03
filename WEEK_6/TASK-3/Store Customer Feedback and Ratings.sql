
-- WEEK 6: PRODUCT REVIEW AND RATING MANAGEMENT SYSTEM
-- TASK 3: STORE CUSTOMER FEEDBACK AND RATINGS

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- STEP 2: INSERT FIRST CUSTOMER REVIEW
INSERT INTO Review
(Review_ID, Customer_ID, Product_ID, Rating, Review_Text, Review_Date)
SELECT
    'R101', Customer_ID, Product_ID, 5,
    'Excellent performance', '2026-12-03'
FROM (
    SELECT DISTINCT O.Customer_ID, OD.Product_ID
    FROM Orders O
    INNER JOIN Order_Details OD
        ON O.Order_ID = OD.Order_ID
    ORDER BY O.Customer_ID, OD.Product_ID
) AS Purchased
LIMIT 1 OFFSET 0;

-- STEP 3: INSERT SECOND CUSTOMER REVIEW
INSERT INTO Review
(Review_ID, Customer_ID, Product_ID, Rating, Review_Text, Review_Date)
SELECT
    'R102', Customer_ID, Product_ID, 4,
    'Good product quality', '2026-12-03'
FROM (
    SELECT DISTINCT O.Customer_ID, OD.Product_ID
    FROM Orders O
    INNER JOIN Order_Details OD
        ON O.Order_ID = OD.Order_ID
    ORDER BY O.Customer_ID, OD.Product_ID
) AS Purchased
LIMIT 1 OFFSET 1;

-- STEP 4: INSERT THIRD CUSTOMER REVIEW
INSERT INTO Review
(Review_ID, Customer_ID, Product_ID, Rating, Review_Text, Review_Date)
SELECT
    'R103', Customer_ID, Product_ID, 3,
    'Average product quality', '2026-12-03'
FROM (
    SELECT DISTINCT O.Customer_ID, OD.Product_ID
    FROM Orders O
    INNER JOIN Order_Details OD
        ON O.Order_ID = OD.Order_ID
    ORDER BY O.Customer_ID, OD.Product_ID
) AS Purchased
LIMIT 1 OFFSET 2;

-- STEP 5: DISPLAY ALL CUSTOMER REVIEWS
SELECT * FROM Review;

-- STEP 6: UPDATE REVIEW COMMENTS
UPDATE Review
SET Review_Text = 'Very good product quality'
WHERE Review_ID = 'R103';

-- STEP 7: VERIFY UPDATED REVIEW
SELECT *
FROM Review
WHERE Review_ID = 'R103';

-- STEP 8: DELETE INAPPROPRIATE OR INVALID REVIEW
DELETE FROM Review
WHERE Review_ID = 'R103';

-- STEP 9: VERIFY DELETED REVIEW
SELECT *
FROM Review
WHERE Review_ID = 'R103';
