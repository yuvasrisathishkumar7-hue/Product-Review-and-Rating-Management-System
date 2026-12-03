
-- WEEK 6: PRODUCT REVIEW AND RATING MANAGEMENT SYSTEM
-- TASK 1: CREATE REVIEW AND RATING TABLE

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- STEP 2: CREATE REVIEW TABLE
CREATE TABLE Review (
    Review_ID VARCHAR(10) PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Rating INT NOT NULL,
    Review_Text VARCHAR(500),
    Review_Date DATE NOT NULL,

    CONSTRAINT fk_review_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customer(Customer_ID),

    CONSTRAINT fk_review_product
        FOREIGN KEY (Product_ID)
        REFERENCES Product(Product_ID),

    CONSTRAINT chk_review_rating
        CHECK (Rating BETWEEN 1 AND 5)
);

-- STEP 3: DISPLAY REVIEW TABLE STRUCTURE
DESC Review;

-- STEP 4: DISPLAY ALL REVIEW RECORDS
SELECT * FROM Review;
