CREATE DATABASE Manufacturing_Downtime;

USE Manufacturing_Downtime;


CREATE TABLE products (
    product        VARCHAR(20) NOT NULL PRIMARY KEY,
    flavor         VARCHAR(50),
    size           VARCHAR(20),
    min_batch_time INT
)

CREATE TABLE downtime_factors (
    factor         INT NOT NULL PRIMARY KEY,
    description    VARCHAR(100),
    operator_error VARCHAR(5)
)

CREATE TABLE production (
    date         DATE,
    product        VARCHAR(20),
    batch          INT NOT NULL PRIMARY KEY,
    operator       VARCHAR(50),
    start_time     TIME(0),
    end_time       TIME(0),
    duration_min   FLOAT
)

CREATE TABLE line_downtime (
    batch            INT,
    factor           INT,
    downtime_minutes FLOAT
)


BULK INSERT products
FROM 'C:\Users\User\Desktop\Graduation Project\csv_export\Products.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a');

BULK INSERT downtime_factors
FROM 'C:\Users\User\Desktop\Graduation Project\csv_export\Downtime factors.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a');

BULK INSERT production
FROM 'C:\Users\User\Desktop\Graduation Project\csv_export\Line productivity.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a');

BULK INSERT line_downtime
FROM 'C:\Users\User\Desktop\Graduation Project\csv_export\Line downtime.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a');


ALTER TABLE production ADD FOREIGN KEY (product) REFERENCES products(product);
ALTER TABLE line_downtime ADD FOREIGN KEY (batch)  REFERENCES production(batch);
ALTER TABLE line_downtime ADD FOREIGN KEY (factor) REFERENCES downtime_factors(factor);

/* ==========================================================
   SECTION 1: BASIC OVERVIEW
   ========================================================== */

-- Q1: Number of products, batches, operators, downtime records, causes
SELECT
    (SELECT COUNT(*)                 FROM products)                  as Products,
    (SELECT COUNT(*)                 FROM production)                as Batches,
    (SELECT COUNT(DISTINCT operator) FROM production)                as Operators,
    (SELECT COUNT(*)                 FROM line_downtime)             as "Downtime Records",
    (SELECT COUNT(*)                 FROM downtime_factors)          as "Downtime Causes"


-- Q2: What period does the data cover?
SELECT MIN(date)                               as "First Day",
       MAX(date)                               as "Last Day",
       COUNT(DISTINCT date)                    as "Production Days"
FROM production


-- Q3: What is the average downtime per batch?
SELECT FORMAT(SUM(ld.downtime_minutes) / (SELECT COUNT(*) FROM production), 'n2')
           as "Average Downtime Per Batch"
FROM line_downtime ld

-- Q4: What are the total production time and total downtime, and what share is downtime?
SELECT
    (SELECT SUM(duration_min)     FROM production) as "Total Production Minutes",
    (SELECT SUM(downtime_minutes)  FROM line_downtime) as "Total Downtime minutes",
    Format( (SELECT SUM(downtime_minutes) FROM line_downtime)
                / (SELECT SUM(duration_min)    FROM production), 'p2') as "Downtime Percentage";


/* ==========================================================
   SECTION 2: PRODUCTION QUESTIONS
   ========================================================== */
-- Q5: How many batches and how much production time per product?
SELECT p.product as Product, 
       p.flavor as Flavor, 
       p.size as Size,
       COUNT(*)             as Batches,
       SUM(pr.duration_min) as "Total Minutes",
       format(AVG(pr.duration_min),'n2') as "Average Batch Minutes"
FROM production pr
JOIN products p ON p.product = pr.product
GROUP BY p.product, p.flavor, p.size
ORDER BY batches DESC


-- Q6: Which operator runs the most batches, and how fast are they on average?
SELECT operator as Operator,
       COUNT(*)          as Batches,
       format(AVG(duration_min),'n2') as "Average Minutes"
FROM production
GROUP BY operator
ORDER BY Batches desc


-- Q7: How many batches were produced each day?
SELECT date as "Date",
       COUNT(*)          as Batches,
       SUM(duration_min) as "Total Minutes"
FROM production
GROUP BY date
ORDER BY date


-- Q8: What are the 5 longest batches?
SELECT TOP 5 batch as Batch, product as Product, operator as Operator, duration_min as "Duration (minutes)"
FROM production
ORDER BY duration_min DESC


/* ==========================================================
   SECTION 3: DOWNTIME QUESTIONS
   ========================================================== */

-- Q9: What are the top causes of downtime?
SELECT f.description as "Reason",
       COUNT(*)                as Occurrences,
       SUM(ld.downtime_minutes) as "Total Minutes"
FROM line_downtime ld
JOIN downtime_factors f ON f.factor = ld.factor
GROUP BY f.description
ORDER BY "Total Minutes" DESC


-- Q10: How much downtime is caused by operator error versus other causes?
SELECT f.operator_error as "Operation Error",
       COUNT(*)                as Occurrences,
       SUM(ld.downtime_minutes) as "Total Minutes"
FROM line_downtime ld
JOIN downtime_factors f ON f.factor = ld.factor
GROUP BY f.operator_error


-- Q11: Which operator is linked to the most downtime?
SELECT pr.operator as Operator,
       SUM(ld.downtime_minutes) as "Total Downtime"
FROM line_downtime ld
JOIN production pr ON pr.batch = ld.batch
GROUP BY pr.operator
ORDER BY "Total Downtime" DESC


-- Q12: Which operator has the most downtime caused by operator error?
SELECT pr.operator as Operator,
       SUM(ld.downtime_minutes) as "Error Downtime"
FROM line_downtime ld
JOIN production pr       ON pr.batch  = ld.batch
JOIN downtime_factors f  ON f.factor  = ld.factor
WHERE f.operator_error = 'Yes'
GROUP BY pr.operator
ORDER BY "Error Downtime" DESC


-- Q13: Which products have the most downtime?
SELECT pr.product as Product,
       SUM(ld.downtime_minutes) as "Total Downtime"
FROM line_downtime ld
JOIN production pr ON pr.batch = ld.batch
GROUP BY pr.product
ORDER BY "Total Downtime" DESC



-- Q14: What is the main downtime cause for each product?
with Ranked_DownTime_Reason as
(SELECT pr.product,
           f.description,
           SUM(ld.downtime_minutes) as total_minutes,
           RANK() OVER (PARTITION BY pr.product
                        ORDER BY SUM(ld.downtime_minutes) DESC) as rnk
    FROM line_downtime ld
    JOIN production pr      ON pr.batch = ld.batch
    JOIN downtime_factors f ON f.factor = ld.factor
    GROUP BY pr.product, f.description)

SELECT product as Product, description as Description, total_minutes as "Total Minutes"
FROM Ranked_DownTime_Reason
WHERE rnk = 1


/* ==========================================================
   SECTION 4: EFFICIENCY QUESTIONS
   ========================================================== */

-- Q15: Which batches took longer than the product's minimum batch time?
SELECT pr.batch as Batch,
       pr.product as Product,
       pr.duration_min as "Duration (minutes)",
       p.min_batch_time as "Minimum Batch time",
       pr.duration_min - p.min_batch_time as "Extra Minutes"
FROM production pr
JOIN products p ON p.product = pr.product
WHERE pr.duration_min > p.min_batch_time
ORDER BY "Extra Minutes" DESC


-- Q16: What share of each batch's time was downtime?
SELECT pr.batch as Batch,
       pr.product as Product,
       pr.duration_min as "Duration (minutes)",
       ISNULL(SUM(ld.downtime_minutes), 0) as Downtime,
       format(ISNULL(SUM(ld.downtime_minutes), 0) / pr.duration_min, 'p') as "Downtime Percentage"
FROM production pr
LEFT JOIN line_downtime ld ON ld.batch = pr.batch
GROUP BY pr.batch, pr.product, pr.duration_min
ORDER BY "Downtime Percentage" DESC


-- Q17: Which batches had no downtime at all?
SELECT pr.batch as "Batches with no downtime",
       pr.product as Product,
       pr.operator as Operator
FROM production pr
LEFT JOIN line_downtime ld ON ld.batch = pr.batch
WHERE ld.batch IS NULL


-- Q18: Do larger bottle sizes have more downtime? (total and per batch)
SELECT p.size as Size,
       COUNT(DISTINCT pr.batch)                                   as Batches,
       ISNULL(SUM(ld.downtime_minutes), 0)                        as "Total Downtime",
      format( ISNULL(SUM(ld.downtime_minutes), 0) 
      /      COUNT(DISTINCT pr.batch),'n2')                          as "Downtime per Batch"
FROM production pr
JOIN products p ON p.product = pr.product
LEFT JOIN line_downtime ld ON ld.batch = pr.batch
GROUP BY p.size


/* ==========================================================
   SECTION 5: DAILY AND BATCH-LEVEL QUESTIONS
   ========================================================== */

-- Q19: Which days had the most downtime, and how many incidents occurred?
SELECT pr.date as "Date",
       COUNT(*)                 as Incidents,
       SUM(ld.downtime_minutes) as "Total Downtime"
FROM line_downtime ld
JOIN production pr ON pr.batch = ld.batch
GROUP BY pr.date
ORDER BY "Total Downtime" DESC

-- Q20: Which batches had 3 or more downtime incidents?
SELECT pr.batch as Batch,
       pr.product as Product,
       pr.operator as Operator,
       COUNT(*)                 as Incidents,
       SUM(ld.downtime_minutes) as "Total Downtime"
FROM line_downtime ld
JOIN production pr ON pr.batch = ld.batch
GROUP BY pr.batch, pr.product, pr.operator
HAVING COUNT(*) >= 3
ORDER BY Incidents DESC, "Total Downtime" DESC
