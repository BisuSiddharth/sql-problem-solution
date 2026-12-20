
-- SHOW DATABASES;
-- USE real_state_db;

-- CREATE TABLE Clients(
--     client_id INT PRIMARY KEY,
--     property VARCHAR(100),
--     category VARCHAR(50)
-- );

-- CREATE TABLE Property_Details(
--     property VARCHAR(50) PRIMARY KEY,
--     market_value DECIMAL(15,2),
--     initial_value DECIMAL(15,2)
-- );

-- CREATE TABLE Category(
--     category VARCHAR(50) PRIMARY KEY,
--     percentage_inc DECIMAL(5,2),
--     minimum_funds_to_buy DECIMAL(15,2)
-- );

-- SHOW TABLES;

-- INSERT INTO Clients (client_id, property, category)
-- VALUES
-- (101, 'Green Villa', 'Residential'),
-- (102, 'Skyline Tower', 'Commercial'),
-- (103, 'Lake View', 'Residential'),
-- (104, 'Tech Park', 'Industrial'),
-- (105, 'Green Villa', 'Residential'),
-- (106, 'City Mall', 'Commercial'),
-- (107, 'Tech Park', 'Industrial'),
-- (108, 'Lake View', 'Residential');

-- INSERT INTO Property_Details (property, market_value, initial_value)
-- VALUES
-- ('Green Villa', 8000000, 6000000),
-- ('Skyline Tower', 15000000, 12000000),
-- ('Lake View', 5000000, 4000000),
-- ('Tech Park', 25000000, 20000000),
-- ('City Mall', 18000000, 15000000);


-- INSERT INTO Category (category, percentage_inc, minimum_funds_to_buy)
-- VALUES
-- ('Residential', 15, 2000000),
-- ('Commercial', 20, 5000000),
-- ('Industrial', 25, 10000000);

-- SELECT * FROM Clients;
-- SELECT * FROM Property_Details;
-- SELECT * FROM Category;


-- SELECT 
--     a.client_id, 
--     a.property, 
--     c.category,     
--     b.initial_value, 
--     b.market_value, 
--     c.percentage_inc
-- FROM Clients a 
-- JOIN Property_Details b 
-- ON a.property = b.property 
-- JOIN Category c 
-- ON a.category = c.category
-- ORDER BY a.client_id;


-- SELECT
--     a.category AS Category,
--     b.initial_value AS Initial_Value,
--     b.market_value AS Market_Value,
--     b.property,
--     b.market_value - b.initial_value AS appreciation_value,
--     ROUND(100 * (b.market_value - b.initial_value) / NULLIF(b.initial_value, 0), 2) AS appreciation_percentage,
--     ROUND(b.initial_value * (1 + (c.percentage_inc / 100)), 2) AS expected_value,
--     ROUND(b.market_value - b.initial_value * (1 + (c.percentage_inc / 100)), 2) AS Difference
-- FROM Clients a JOIN Property_Details b
-- ON a.property = b.property JOIN Category c
-- ON a.category = c.category;

-- SELECT
--     a.client_id,
--     a.property,
--     a.category,
--     b.market_value,
--     c.minimum_funds_to_buy,
--     SUM(b.market_value) OVER(PARTITION BY client_id) AS total_client_value
-- FROM Clients a JOIN Property_Details b 
-- ON a.property = b.property JOIN Category c
-- ON a.category = c.category;


WITH Portfolio AS (
    SELECT
        a.client_id,
        a.property,
        a.category,
        b.market_value,
        SUM(b.market_value) OVER(
            PARTITION BY a.client_id
        ) AS total_client_value
    FROM Clients a
    JOIN Property_Details b
        ON a.property = b.property
    JOIN Category c
        ON a.category = c.category
)

SELECT
    client_id,
    property,
    category,
    market_value,
    total_client_value,

    RANK() OVER(
        PARTITION BY category
        ORDER BY total_client_value DESC
    ) AS portfolio_rank,

    DENSE_RANK() OVER(
        PARTITION BY category
        ORDER BY market_value DESC
    ) AS property_rank

FROM Portfolio;







