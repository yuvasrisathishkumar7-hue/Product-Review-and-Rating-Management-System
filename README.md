# E-COMMERCE ORDER MANAGEMENT DATABASE SYSTEM

## WEEK 6: PRODUCT REVIEW AND RATING MANAGEMENT SYSTEM

### PROJECT OVERVIEW

The Product Review and Rating Management System is designed to collect and manage customer feedback about purchased products. This module allows customers to provide ratings and reviews, helping the company analyze product performance and customer satisfaction.

This module is integrated with the existing Customer and Product modules using SQL relationships.

### OBJECTIVES

- Create a Review table to store customer feedback.
- Establish relationships between Customer, Product, and Review tables.
- Store customer reviews and product ratings.
- Retrieve product review details.
- Calculate average product ratings.
- Identify highly rated products and products requiring improvement.
- Generate product rating and customer feedback reports.

### MODULE FEATURES

1. **Review Table Creation:** Create a Review table with appropriate constraints.
2. **Relationship Management:** Establish foreign key relationships with Customer and Product tables.
3. **Customer Feedback Management:** Insert, update, and delete customer reviews.
4. **Review Retrieval:** Retrieve product reviews, customer names, and recent feedback.
5. **Average Rating Analysis:** Calculate average ratings and review counts for products.
6. **Product Rating Analysis:** Identify highly rated products, most reviewed products, and products requiring improvement.

### DATABASE TABLE STRUCTURE

**Table Name: Review**

| Column Name | Description |
|---|---|
| Review_ID | Unique review identifier |
| Customer_ID | Customer reference |
| Product_ID | Product reference |
| Rating | Product rating (1–5) |
| Review_Text | Customer comments |
| Review_Date | Date of review |

### CONSTRAINTS USED

- PRIMARY KEY – Uniquely identifies each review.
- FOREIGN KEY – Connects Review with Customer and Product.
- NOT NULL – Ensures required fields contain values.
- CHECK – Restricts ratings between 1 and 5.

### TASKS COMPLETED

- Task 1: Create Review and Rating Tables.
- Task 2: Establish Relationships.
- Task 3: Store Customer Feedback and Ratings.
- Task 4: Retrieve Product Review Details.
- Task 5: Calculate Average Product Ratings.
- Task 6: Identify Highly Rated Products.

### SQL CONCEPTS USED

- CREATE TABLE
- INSERT INTO
- UPDATE
- DELETE
- SELECT
- INNER JOIN
- FOREIGN KEY
- PRIMARY KEY
- CHECK Constraint
- GROUP BY
- ORDER BY
- COUNT()
- AVG()
- HAVING
- Subqueries

### TECHNOLOGIES USED

- Database: MySQL
- Query Language: SQL
- Development Tool: MySQL Workbench

### EXPECTED OUTCOMES

- Successful storage of customer reviews and ratings.
- Proper relationships between Customer, Product, and Review tables.
- Retrieval of customer feedback and product review details.
- Calculation of average product ratings.
- Identification of highly rated and low-rated products.
- Generation of product rating and customer feedback reports.

### CONCLUSION

The Week 6 Product Review and Rating Management System was implemented using SQL. The module helps manage customer feedback, analyze product ratings, identify highly rated products, and understand product performance through database reports.
