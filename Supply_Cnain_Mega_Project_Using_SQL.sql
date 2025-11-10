--------PROJECT-2 SUPPLY CHAIN MEGA PROJECT

-------TASK-1

-----Q1) Create a database named as SupplyChainFinanceManagement
Create database SupplyChainFinanceManagement;
USE SupplyChainFinanceManagement;

-----Q2) Create Nine tables which is given below along with there Columns name in the given image 

/*1. dim_customer (describe about the customer information who have interacted with AtliQ hardware.
You can analyze customer demographics, buying behavior,
frequency of purchases)*/

CREATE TABLE dim_customer
(customer_code INT,
customer VARCHAR(150),
Platform VARCHAR(45),
channel VARCHAR(45),
market VARCHAR(45),
sub_zone VARCHAR(45),
region VARCHAR(45));



/*2.dim_product (describe about the products offered by AtliQ hardware. You can analyze product popularity, sales trends, pricing
strategies, and product categories that perform well.)*/

CREATE TABLE dim_product
(Product_code VARCHAR(45),
division VARCHAR(45),
segment VARCHAR(45),
category VARCHAR(45),
product VARCHAR(200),
variant VARCHAR(45),
);



/* 3. fact_forecast_monthly (describe the AtliQ’s monthly sales prediction information or forecast data like all the estimated quantity of products that we are expecting in the coming future
so that we can manage the inventory properly)*/
CREATE TABLE fact_forecast_monthly (
date DATE,
fiscal_year INT,
product_code VARCHAR(45),
customer_code INT,
forecast_quantity INT,
dim_customer_customer_code INT,
dim_product_product_code VARCHAR(45)
);



-----4. fact_freight_cost (describe about the AtliQ’s transportation information for all fiscal years and markets.)
CREATE TABLE fact_freight_cost (
market VARCHAR(45),
fiscal_year INT,
freight_pct DECIMAL(5,4),
other_cost_pct DECIMAL(5,4)
);



-----5. fact_gross_price (describe the gross price for each unique product that AtliQ sells for a given fiscal year.)

CREATE TABLE fact_gross_price (
product_code VARCHAR(45),
fiscal_year INT,
gross_price DECIMAL(15,4),
dim_product_product_code VARCHAR(45)
);


/* 6. fact_manufacturing_cost (describe about AtliQ’s product manufacturing information related to COGS amount [summation of Manufacturing Cost, Freight Cost ( Transportation),Other
Cost] that needs to be deducted from net sales)*/

CREATE TABLE fact_manufacturing_cost (
    product_code VARCHAR(45),
    cost_year INT,
    manufacturing_cost DECIMAL(15,4),
    dim_product_product_code VARCHAR(45)
);

/*7.fact_post_invoice_deductions (describe about AtliQ’s postinvoice-deduction information related to post invoice amount 
that needs to be deducted for per product when we get the net
Sales.)*/

CREATE TABLE fact_post_invoice_deductions (
    customer_code INT,
    product_code VARCHAR(45),
    date DATE,
    discounts_pct DECIMAL(5,4),
    other_deductions_pct DECIMAL(5,4)
);


/*8. fact_pre_invoice_deductions (describe about AtliQ’s preinvoice-deduction amount(which is basically the yearly discount
agreements made at the beginning of each financial year) that
needs to be deducted from the gross sales)*/
CREATE TABLE fact_pre_invoice_deductions (
    customer_code INT,
    fiscal_year INT,
    pre_invoice_discount_pct DECIMAL(5,4)
);



/*9. fact_sales_monthly (describe the AtliQ’s monthly sales
transaction information which aggregates sales data,
summarizing revenue generated from each transaction)*/

CREATE TABLE fact_sales_monthly
(date Date,
Product_code VARCHAR(45),
Customer_code INT,
Sold_quantity INT,
dim_customer_customer_code INT,
fact_post_invoice_deductions_customer_code INT,
fact_post_invoice_deductions_product_code VARCHAR(45),
fact_post_invoice_deductions_date DATE,
fact_pre_invoice_deductions_customer_code INT,
fact_pre_invoice_deductions_fiscal_year INT
);

-------Task-2


-----Q1) After creating the tables insert the given records which is in -the below image in respective tables:

INSERT INTO dim_customer
VALUES
('70020104', 'Atliq e Store', 'E-Commerce', 'Direct', 'Austria', 'NE', 'EU'),
('70021096', 'Atliq e Store', 'E-Commerce', 'Direct', 'United Kingdom', 'NE', 'EU'),
('70022084', 'Atliq Exclusive', 'Brick & Mortar', 'Direct', 'USA', 'NA', 'NA'),
('70022085', 'Atliq e Store', 'E-Commerce', 'Direct', 'USA', 'NA', 'NA'),
('70023031', 'Atliq Exclusive', 'Brick & Mortar', 'Direct', 'Canada', 'NA', 'NA'),
('70023032', 'Atliq e Store', 'E-Commerce', 'Direct', 'Canada', 'NA', 'NA'),
('70026206', 'Atliq e Store', 'E-Commerce', 'Direct', 'Mexico', 'LATAM', 'LATAM'),
('70027208', 'Atliq e Store', 'E-Commerce', 'Direct', 'Brazil', 'LATAM', 'LATAM'),
('80001019', 'Neptune', 'Brick & Mortar', 'Distributor', 'China', 'ROA', 'APAC'),
('80006154', 'Synthetic', 'Brick & Mortar', 'Distributor', 'Philiphines', 'ROA', 'APAC'),
('80006155', 'Novus', 'Brick & Mortar', 'Distributor', 'Philiphines', 'ROA', 'APAC');

INSERT INTO fact_freight_cost
VALUES
('Germany', 2020, 0.0226, 0.0060),
('Germany', 2021, 0.0226, 0.0060),
('Germany', 2022, 0.0226, 0.0060),
('India', 2018, 0.0244, 0.0060),
('India', 2019, 0.0219, 0.0057),
('India', 2020, 0.0309, 0.0029),
('India', 2021, 0.0309, 0.0029),
('Indonesia', 2018, 0.0190, 0.0042),
('Indonesia', 2019, 0.0187, 0.0052),
('Indonesia', 2020, 0.0195, 0.0023);

INSERT INTO fact_forecast_monthly
VALUES
('2017-09-01', 2018, 'A0118150101', 70002017, 18, NULL, NULL),
('2017-09-01', 2018, 'A0118150101', 70002018, 11, NULL, NULL),
('2017-09-01', 2018, 'A0118150101', 70003181, 9, NULL, NULL),
('2017-09-01', 2018, 'A0118150101', 70003182, 6, NULL, NULL),
('2017-09-01', 2018, 'A0118150101', 70006157, 5, NULL, NULL),
('2017-09-01', 2018, 'A0118150101', 70006158, 6, NULL, NULL),
('2017-09-01', 2018, 'A0118150101', 70007198, 4, NULL, NULL),
('2017-09-01', 2018, 'A0118150101', 70008169, 7, NULL, NULL),
('2017-09-01', 2018, 'A0118150101', 70008170, 8, NULL, NULL),
('2017-09-01', 2018, 'A0118150101', 70011193, 5, NULL, NULL);


INSERT INTO fact_gross_price
VALUES
('A0118150101', 2018, 15.3952, NULL),
('A0118150101', 2019, 14.4392, NULL),
('A0118150101', 2020, 16.2323, NULL),
('A0118150101', 2021, 19.0573, NULL),
('A0118150102', 2018, 19.5875, NULL),
('A0118150102', 2019, 18.5595, NULL),
('A0118150102', 2020, 19.8577, NULL),
('A0118150102', 2021, 21.4565, NULL),
('A0118150103', 2019, 19.3630, NULL),
('A0118150103', 2020, 22.1317, NULL);


INSERT INTO fact_manufacturing_cost
VALUES
('A0118150101', 2018, 4.6190, NULL),
('A0118150101', 2019, 4.2033, NULL),
('A0118150101', 2020, 5.0207, NULL),
('A0118150101', 2021, 5.5172, NULL),
('A0118150102', 2018, 5.6036, NULL),
('A0118150102', 2019, 5.3235, NULL),
('A0118150102', 2020, 5.7180, NULL),
('A0118150102', 2021, 6.2835, NULL),
('A0118150103', 2018, 5.9469, NULL),
('A0118150103', 2019, 5.5306, NULL),
('A0118150103', 2020, 6.3264, NULL);

INSERT INTO fact_post_invoice_deductions 
VALUES
(70002017, 'A0118150101', '2017-09-01', 0.2660, 0.0719),
(70002017, 'A0118150101', '2017-10-01', 0.3090, 0.0976),
(70002017, 'A0118150101', '2017-11-01', 0.3313, 0.0752),
(70002017, 'A0118150101', '2018-01-01', 0.2958, 0.0720),
(70002017, 'A0118150101', '2018-02-01', 0.2635, 0.0793),
(70002017, 'A0118150101', '2018-03-01', 0.3020, 0.1007),
(70002017, 'A0118150101', '2018-05-01', 0.3123, 0.2231),
(70002017, 'A0118150101', '2018-06-01', 0.1530, 0.0820),
(70002017, 'A0118150101', '2018-07-01', 0.3208, 0.0791),
(70002017, 'A0118150101', '2018-09-01', 0.1363, 0.0929),
(70002017, 'A0118150101', '2018-10-01', 0.1542, 0.1288);

INSERT INTO dim_product
VALUES
('A1919150403', 'P&A', 'Peripherals', 'MotherBoard', 'AQ MB Lito', 'Plus 2'),
('A1920150404', 'P&A', 'Peripherals', 'MotherBoard', 'AQ MB Lito', 'Premium'),
('A2020150501', 'P&A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Standard'),
('A2020150502', 'P&A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Premium'),
('A2021150503', 'P&A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Plus 1'),
('A2021150504', 'P&A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Plus 2'),
('A2118150101', 'P&A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 1'),
('A2118150102', 'P&A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 2'),
('A2118150103', 'P&A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 1'),
('A2118150104', 'P&A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 2'),
('A2118150105', 'P&A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Premium 1');

INSERT INTO fact_pre_invoice_deductions	
VALUES
('70002017', 2018, 0.0824),
('70002017', 2019, 0.0777),
('70002017', 2020, 0.0735),
('70002017', 2021, 0.0703),
('70002017', 2022, 0.1057),
('70002018', 2018, 0.2956),
('70002018', 2019, 0.2577),
('70002018', 2020, 0.2255),
('70002018', 2021, 0.2061),
('70002018', 2022, 0.2931),
('70003181', 2018, 0.0536);



INSERT INTO fact_sales_monthly
VALUES
('2017-09-01', 'A0118150101', '70002017', 51, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70002018', 77, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70003181', 17, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70003182', 6, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70006157', 5, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70006158', 7, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70007198', 29, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70007199', 34, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70008169', 22, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70008170', 5, NULL, NULL, NULL, NULL, NULL, NULL),
('2017-09-01', 'A0118150101', '70011193', 10, NULL, NULL, NULL, NULL, NULL, NULL);


-----Task-3

------Q1) Assume calendar_date is '2023-07-15'. Apply the function to this date and explain what value it will return as the fiscal year.

SELECT CASE 
WHEN MONTH('2023-07-15') >= 4 THEN YEAR('2023-07-15')
ELSE YEAR('2023-07-15')-1
END AS fiscal_year;


-----Q2) Analyzing Gross Sales: Monthly Product Transactions Report

/* Write a Query for making report on monthly product transactions, including details such as date, product code,
product name, variant, sold quantity, gross price, and gross price total. The query should involves joining several tables and
filtering results based on customer code and fiscal year.*/

SELECT
    s.date,
    s.product_code,
    p.product,
    p.variant,
    s.sold_quantity,
    gp.gross_price,
    (s.sold_quantity * gp.gross_price) AS gross_price_total
FROM
    fact_sales_monthly s
    INNER JOIN dim_product p ON s.product_code = p.product_code
    INNER JOIN fact_gross_price gp 
        ON s.product_code = gp.product_code 
        AND gp.fiscal_year = 2017
WHERE
    s.customer_code = '70002017'
    AND gp.fiscal_year = 2017
ORDER BY
    s.date, s.product_code;



------------Task-4

/* Sales Trend Analysis:

Query the fact_monthly_sales table to identify the monthly sales
trend for each product. How do the sales volumes fluctuate over
time?*/

SELECT
    product_code,
    YEAR(date) AS sales_year,
    MONTH(date) AS sales_month,
    SUM(sold_quantity) AS monthly_sales_volume
FROM
    fact_sales_monthly
GROUP BY
    product_code, YEAR(date), MONTH(date)
ORDER BY
    product_code, sales_year, sales_month;



                  Customer Segmentation:



/*Utilizing the dim_customer table, segment customers based on
their purchasing behavior. Which customer segments contribute
the most to sales revenue?*/

SELECT 
    c.platform,
    c.channel,
    c.market,
    c.region,
    SUM(COALESCE(s.sold_quantity, 0) * COALESCE(gp.gross_price, 0)) AS total_sales_revenue
FROM 
    dim_customer c
    LEFT JOIN fact_sales_monthly s ON c.customer_code = s.customer_code
    LEFT JOIN fact_gross_price gp 
        ON s.product_code = gp.product_code 
        AND gp.fiscal_year = CASE WHEN MONTH(s.date) >= 4 THEN YEAR(s.date) ELSE YEAR(s.date)-1 END
GROUP BY 
    c.platform, c.channel, c.market, c.region
ORDER BY 
    total_sales_revenue DESC;







                  Product Performance Comparison:
/*Compare the performance of products in terms of sales quantity
and revenue generated. Which products are the top performers,
and which ones need improvement?*/

select * from dim_product;
SELECT
    p.product_code,
    p.product,
    p.variant,
    SUM(s.sold_quantity) AS total_quantity_sold,
    SUM(s.sold_quantity * gp.gross_price) AS total_revenue_generated
FROM
    dim_product p
    LEFT JOIN fact_sales_monthly s ON p.product_code = s.product_code
    LEFT JOIN fact_gross_price gp 
        ON p.product_code = gp.product_code 
        AND gp.fiscal_year = 
            CASE WHEN MONTH(s.date) >= 4 THEN YEAR(s.date) ELSE YEAR(s.date) - 1 END
GROUP BY
    p.product_code,
    p.product,
    p.variant
ORDER BY
    total_revenue_generated DESC;




                    Market Expansion Opportunities:
/*Analyze the fact_forecast_monthly table to identify potential
market expansion opportunities. Which markets show the highest
forecasted demand growth?*/
-- Forecast vs historical sales growth by market and fiscal year



select * from fact_forecast_monthly;


WITH MarketForecast AS (
  SELECT
    c.market,
    YEAR(f.date) AS year,
    MONTH(f.date) AS month,
    SUM(f.forecast_quantity) AS forecast_quantity
  FROM fact_forecast_monthly f
  JOIN dim_customer c ON f.customer_code = c.customer_code
  GROUP BY c.market, YEAR(f.date), MONTH(f.date)
),
GrowthCalc AS (
  SELECT
    market,
    forecast_quantity,
    LAG(forecast_quantity) OVER (PARTITION BY market ORDER BY year, month) AS prev_forecast
  FROM MarketForecast
)
SELECT
  market,
  ROUND(AVG((forecast_quantity - prev_forecast) * 100.0 / prev_forecast), 2) AS avg_monthly_growth_pct
FROM GrowthCalc
WHERE prev_forecast IS NOT NULL
GROUP BY market
ORDER BY avg_monthly_growth_pct DESC;






                      /*Cost Analysis:
Calculate the total manufacturing cost for each product and
compare it with the gross price to determine profitability. Which
products have the highest profit margins?*/

SELECT
    p.product_code,
    p.product,
    p.variant,
    SUM(m.manufacturing_cost) AS total_manufacturing_cost,
    AVG(g.gross_price) AS avg_gross_price,
    AVG(g.gross_price) - SUM(m.manufacturing_cost) AS profit,
    ((AVG(g.gross_price) - SUM(m.manufacturing_cost)) / AVG(g.gross_price)) * 100 AS profit_margin_pct
FROM
    dim_product p
    LEFT JOIN fact_manufacturing_cost m ON p.product_code = m.product_code
    LEFT JOIN fact_gross_price g ON p.product_code = g.product_code AND m.cost_year = g.fiscal_year
GROUP BY
    p.product_code, p.product, p.variant
ORDER BY
    profit_margin_pct DESC;




                  Discount Impact Analysis:
/*Assess the impact of pre-invoice discounts on sales revenue.
How do varying discount levels affect overall revenue and
customer retention?*/
SELECT 
    s.customer_code,
    c.customer AS customer_name,
    s.product_code,
    p.product AS product_name,
    g.fiscal_year,
    SUM(s.sold_quantity) AS total_sold_qty,
    g.gross_price,
    pre.pre_invoice_discount_pct,
    ROUND(SUM(s.sold_quantity * g.gross_price), 2) AS gross_revenue,
    ROUND(SUM(s.sold_quantity * g.gross_price * (1 - pre.pre_invoice_discount_pct)), 2) AS net_revenue_after_discount,
    ROUND(SUM(s.sold_quantity * g.gross_price * pre.pre_invoice_discount_pct), 2) AS discount_value
FROM fact_sales_monthly s
JOIN dim_product p ON s.product_code = p.product_code
JOIN dim_customer c ON s.customer_code = c.customer_code
JOIN fact_gross_price g ON g.product_code = s.product_code
JOIN fact_pre_invoice_deductions pre 
    ON pre.customer_code = s.customer_code AND pre.fiscal_year = g.fiscal_year
GROUP BY s.customer_code, c.customer, s.product_code, p.product, g.fiscal_year, g.gross_price, pre.pre_invoice_discount_pct
ORDER BY pre.pre_invoice_discount_pct DESC;





                  /* Market-specific Freight Costs:
Determine the average freight costs for different markets over
the years. Are there any noticeable trends or outliers in freight
expenses?*/

SELECT 
    market,
    ROUND(AVG(freight_pct), 4) AS avg_freight_cost
FROM fact_freight_cost
GROUP BY market
ORDER BY avg_freight_cost DESC;


                            /*Seasonal Sales Patterns:
Explore the fact_monthly_sales table to identify seasonal sales
patterns. How do sales volumes vary throughout the year, and
are there any recurring trends?*/

SELECT
    MONTH(date) AS sales_month,
    AVG(sold_quantity) AS avg_monthly_sales_volume,
    SUM(sold_quantity) AS total_sales_volume
FROM fact_sales_monthly
GROUP BY MONTH(date)
ORDER BY sales_month;



                       /*Customer Loyalty Analysis:
Analyze customer purchase frequency and retention rates over
time. Which customers exhibit the highest levels of loyalty, and
how can their behavior be leveraged for targeted marketing
campaigns?*/

SELECT 
    s.customer_code,
    c.customer AS customer_name,
    COUNT(DISTINCT CONCAT(YEAR(s.date), '-', MONTH(s.date))) AS months_active,
    COUNT(*) AS total_transactions,
    SUM(s.sold_quantity) AS total_quantity_purchased
FROM fact_sales_monthly s
JOIN dim_customer c 
    ON s.customer_code = c.customer_code
GROUP BY s.customer_code, c.customer
ORDER BY months_active DESC, total_quantity_purchased DESC;




                           /* Forecast Accuracy Evaluation:
Evaluate the accuracy of sales forecasts by comparing forecasted
quantities with actual sales data. Are there any significant
discrepancies, and how can forecast models be improved?*/

SELECT 
    c.market,
    f.product_code,
    YEAR(f.date) AS year,
    MONTH(f.date) AS month,
    SUM(f.forecast_quantity) AS total_forecast_quantity,
    SUM(s.sold_quantity) AS total_actual_sales,
    ROUND((SUM(f.forecast_quantity) - SUM(s.sold_quantity)), 2) AS quantity_difference,
    ROUND(((SUM(f.forecast_quantity) - SUM(s.sold_quantity)) * 100.0 / NULLIF(SUM(s.sold_quantity), 0)), 2) AS forecast_error_pct
FROM fact_forecast_monthly f
JOIN fact_sales_monthly s 
    ON f.product_code = s.product_code
   AND f.customer_code = s.customer_code
   AND f.date = s.date
JOIN dim_customer c 
    ON f.customer_code = c.customer_code
GROUP BY 
    c.market, f.product_code, YEAR(f.date), MONTH(f.date)
ORDER BY 
    forecast_error_pct DESC;





                            Channel Performance Assessment:
Compare sales performance across different sales channels (e.g.,
E-Commerce vs. Brick & Mortar). Which channels are most
effective in driving sales, and are there any opportunities for
optimization?


SELECT 
    d.channel,
    SUM(f.Sold_quantity) AS total_sold_quantity
FROM 
    fact_sales_monthly f
JOIN 
    dim_customer d
    ON f.Customer_code = d.customer_code
GROUP BY 
    d.channel
ORDER BY 
    total_sold_quantity DESC;




                             Geographical Sales Distribution:
Analyze sales distribution across different geographical regions.
How does sales performance vary by region, and are there any
emerging markets worth focusing on?



SELECT 
    dc.region,
    dc.market,
    SUM(fsm.sold_quantity) AS total_sold_quantity
FROM fact_sales_monthly fsm
LEFT JOIN dim_customer dc 
    ON fsm.customer_code = dc.customer_code
GROUP BY dc.region, dc.market;





                            Customer Acquisition Cost Analysis:
Calculate the customer acquisition cost (CAC) for each market
and channel. Which acquisition channels provide the highest
return on investment (ROI), and where should resources be
allocated for customer acquisition?

SELECT DISTINCT customer_code FROM fact_sales_monthly;
SELECT DISTINCT customer_code FROM dim_customer;


SELECT 
    dc.market,
    dc.channel,
    SUM(fsm.sold_quantity * fgp.gross_price) AS total_revenue,
    SUM(fsm.sold_quantity * fmc.manufacturing_cost) AS total_cogs,
    (SUM(fsm.sold_quantity * fgp.gross_price) - 
     SUM(fsm.sold_quantity * fmc.manufacturing_cost)) AS gross_profit
FROM fact_sales_monthly fsm
LEFT JOIN dim_customer dc 
    ON fsm.customer_code = dc.customer_code
JOIN fact_gross_price fgp 
    ON fsm.product_code = fgp.product_code
JOIN fact_manufacturing_cost fmc 
    ON fsm.product_code = fmc.product_code
GROUP BY dc.market, dc.channel;






                                 Product Mix Optimization:
/*Determine the optimal product mix based on sales volume,
profitability, and market demand. How can product portfolios be
adjusted to maximize overall revenue?*/

SELECT DISTINCT product_code FROM fact_sales_monthly;
SELECT DISTINCT product_code FROM fact_gross_price;
SELECT DISTINCT product_code FROM fact_manufacturing_cost;
SELECT DISTINCT product_code FROM dim_product;

SELECT 
    fsm.product_code,
    dp.product,
    SUM(fsm.sold_quantity) AS qty_sold
FROM fact_sales_monthly fsm
LEFT JOIN dim_product dp 
    ON fsm.product_code = dp.product_code
GROUP BY fsm.product_code, dp.product
ORDER BY qty_sold DESC;




                               /* Customer Lifetime Value Calculation:
Calculate the customer lifetime value (CLV) for each customer
segment. Which segments are the most valuable in terms of
long-term revenue generation?*/


WITH CustomerSales AS (
    SELECT
        f.customer_code,
        SUM(f.sold_quantity * gp.gross_price) AS total_revenue,
        COUNT(DISTINCT f.date) AS purchase_frequency,
        MIN(f.date) AS first_purchase,
        MAX(f.date) AS last_purchase
    FROM fact_sales_monthly f
    LEFT JOIN fact_gross_price gp 
        ON f.product_code = gp.product_code AND YEAR(f.date) = gp.fiscal_year
    GROUP BY f.customer_code
),
CustomerLifeSpan AS (
    SELECT
        customer_code,
        DATEDIFF(day, first_purchase, last_purchase) / 365.0 AS customer_lifespan_years,
        total_revenue,
        purchase_frequency
    FROM CustomerSales
),
CustomerSegment AS (
    SELECT
        c.customer_code,
        c.market,
        c.channel
    FROM dim_customer c
)
SELECT 
    cs.market,
    cs.channel,
    AVG(cl.total_revenue / NULLIF(cl.purchase_frequency, 0) * cl.purchase_frequency * cl.customer_lifespan_years) AS avg_clv
FROM CustomerSegment cs
JOIN CustomerLifeSpan cl ON cs.customer_code = cl.customer_code
GROUP BY cs.market, cs.channel
ORDER BY avg_clv DESC;







                              /* Inventory Management Analysis:
Analyze inventory turnover rates and identify slow-moving or
obsolete products. How can inventory management practices be
optimized to reduce carrying costs and improve cash flow?*/

SELECT 
    dp.category,
    dp.product,
    SUM(fsm.sold_quantity) AS total_sold,
    AVG(ffm.forecast_quantity) AS avg_forecast,
    ROUND(SUM(fsm.sold_quantity) / NULLIF(AVG(ffm.forecast_quantity), 0), 2) AS inventory_turnover_rate
FROM fact_sales_monthly fsm
LEFT JOIN fact_forecast_monthly ffm 
    ON fsm.product_code = ffm.product_code
LEFT JOIN dim_product dp 
    ON fsm.product_code = dp.product_code
GROUP BY dp.category, dp.product
ORDER BY inventory_turnover_rate ASC;


                              /* Price Elasticity Estimation:
Assess the price elasticity of demand for different product
categories. How sensitive are sales volumes to changes in
product prices, and what pricing strategies can be implemented
to maximize revenue?*/


WITH sales_price AS (
    SELECT 
        dp.segment,
        YEAR(fsm.date) AS sales_year,
        AVG(fgp.gross_price) AS avg_price,
        SUM(fsm.sold_quantity) AS total_qty_sold
    FROM fact_sales_monthly fsm
    JOIN fact_gross_price fgp 
        ON fsm.product_code = fgp.product_code
    JOIN dim_product dp 
        ON fsm.product_code = dp.product_code
    GROUP BY dp.segment, YEAR(fsm.date)
),

price_change AS (
    SELECT 
        segment,
        sales_year,
        avg_price,
        total_qty_sold,
        LAG(avg_price) OVER (PARTITION BY segment ORDER BY sales_year) AS prev_price,
        LAG(total_qty_sold) OVER (PARTITION BY segment ORDER BY sales_year) AS prev_qty
    FROM sales_price
)

SELECT 
    segment,
    sales_year,
    ROUND(avg_price, 2) AS current_price,
    ROUND(prev_price, 2) AS previous_price,
    ROUND(total_qty_sold, 2) AS current_qty,
    ROUND(prev_qty, 2) AS previous_qty,
    ROUND(
        ((total_qty_sold - prev_qty) / NULLIF(prev_qty, 0)) /
        ((avg_price - prev_price) / NULLIF(prev_price, 0))
    , 2) AS price_elasticity
FROM price_change
WHERE prev_price IS NOT NULL
ORDER BY segment, sales_year;



                        /*Customer Satisfaction Analysis:
Utilize customer feedback data to assess overall satisfaction
levels and identify areas for improvement. How do customer
satisfaction scores correlate with sales performance?*/
WITH yearly_sales AS (
    SELECT 
        dc.customer_code,
        dc.customer,
        dc.market,
        dc.channel,
        YEAR(fsm.date) AS sales_year,
        SUM(fsm.sold_quantity * fgp.gross_price) AS total_sales_value
    FROM fact_sales_monthly fsm
    JOIN dim_customer dc 
        ON fsm.customer_code = dc.customer_code
    JOIN fact_gross_price fgp 
        ON fsm.product_code = fgp.product_code
    GROUP BY dc.customer_code, dc.customer, dc.market, dc.channel, YEAR(fsm.date)
),
sales_growth AS (
    SELECT 
        customer_code,
        customer,
        market,
        channel,
        sales_year,
        total_sales_value,
        LAG(total_sales_value) OVER (PARTITION BY customer_code ORDER BY sales_year) AS prev_year_sales
    FROM yearly_sales
)
SELECT 
    customer,
    market,
    channel,
    sales_year,
    ROUND(total_sales_value, 2) AS total_sales,
    ROUND(((total_sales_value - prev_year_sales) / NULLIF(prev_year_sales, 0)) * 100, 2) AS sales_growth_pct,
    CASE 
        WHEN ((total_sales_value - prev_year_sales) / NULLIF(prev_year_sales, 0)) > 0.10 THEN 'High satisfaction (growth)'
        WHEN ((total_sales_value - prev_year_sales) / NULLIF(prev_year_sales, 0)) BETWEEN -0.10 AND 0.10 THEN 'Stable satisfaction'
        WHEN ((total_sales_value - prev_year_sales) / NULLIF(prev_year_sales, 0)) < -0.10 THEN 'Declining satisfaction (churn risk)'
        ELSE 'New Customer'
    END AS satisfaction_indicator
FROM sales_growth
WHERE prev_year_sales IS NOT NULL
ORDER BY market, sales_growth_pct DESC;



SELECT COUNT(*) AS match_count
FROM fact_sales_monthly fsm
JOIN dim_customer dc ON fsm.customer_code = dc.customer_code;




----------------------------------Task-5


/*1. Define a user-defined function to calculate the total
forecasted quantity for a given product and fiscal year.*/

CREATE FUNCTION dbo.GetTotalForecastedQuantity 
(
    @ProductCode VARCHAR(50), 
    @FiscalYear INT
)
RETURNS INT
AS
BEGIN
    DECLARE @TotalForecast INT;

    SELECT @TotalForecast = SUM(forecast_quantity)
    FROM fact_forecast_monthly
    WHERE product_code = @ProductCode
      AND fiscal_year = @FiscalYear;

    RETURN ISNULL(@TotalForecast, 0);
END;



2. Write a query to find the customers who made purchases
exceeding the average monthly sales quantity across all
products.

WITH MonthlySales AS (
    SELECT
        customer_code,
        YEAR(date) AS sales_year,
        MONTH(date) AS sales_month,
        SUM(sold_quantity) AS monthly_quantity
    FROM fact_sales_monthly
    GROUP BY customer_code, YEAR(date), MONTH(date)
),
AverageMonthlySales AS (
    SELECT AVG(monthly_quantity) AS avg_monthly_quantity
    FROM MonthlySales
)
SELECT DISTINCT
    customer_code
FROM MonthlySales ms
WHERE ms.monthly_quantity > (SELECT avg_monthly_quantity FROM AverageMonthlySales);

/*3. Create a stored procedure to update the gross price of a
product for a specific fiscal year.*/

CREATE PROCEDURE dbo.UpdateGrossPrice
    @ProductCode VARCHAR(50),
    @FiscalYear INT,
    @NewGrossPrice DECIMAL(18, 2)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE fact_gross_price
    SET gross_price = @NewGrossPrice
    WHERE product_code = @ProductCode
      AND fiscal_year = @FiscalYear;
END;

/*4. Implement a trigger that automatically inserts a record into
the audit log table whenever a new entry is added to the
sales table.*/






/*5. Use a window function to rank products based on their
monthly sales quantity, partitioned by fiscal year.*/

WITH monthly_sales AS (
    SELECT
        YEAR(s.[date])  AS Sales_Year,
        MONTH(s.[date]) AS MonthNumber,
        DATENAME(MONTH, s.[date]) AS MonthName,
        s.product_code,
        p.product AS Product_Name,
        SUM(ISNULL(s.sold_quantity,0)) AS Total_Sold_Quantity
    FROM fact_sales_monthly s
    LEFT JOIN dim_product p
        ON s.product_code = p.product_code
    GROUP BY
        YEAR(s.[date]),
        MONTH(s.[date]),
        DATENAME(MONTH, s.[date]),
        s.product_code,
        p.product
)
, ranked AS (
    SELECT
        ms.*,
        DENSE_RANK() OVER (
            PARTITION BY ms.Sales_Year, ms.MonthNumber
            ORDER BY ms.Total_Sold_Quantity DESC
        ) AS Product_Rank
    FROM monthly_sales ms
)
SELECT
    Sales_Year,
    MonthNumber,
    MonthName,
    product_code,
    Product_Name,
    Total_Sold_Quantity,
    Product_Rank
FROM ranked
WHERE Product_Rank <= 5
ORDER BY Sales_Year, MonthNumber, Product_Rank;



/*6. Utilize the STRING_AGG function to concatenate the
names of all customers who purchased a specific product
within a given timeframe.*/

SELECT 
    s.product_code,
    p.product AS Product_Name,
    STRING_AGG(c.customer, ', ') AS Customers_List
FROM fact_sales_monthly s
JOIN dim_customer c 
    ON s.customer_code = c.customer_code
JOIN dim_product p 
    ON s.product_code = p.product_code
WHERE s.product_code = 'A0118150101'
  AND s.date BETWEEN '2017-09-01' AND '2018-12-31'
GROUP BY s.product_code, p.product;



/*7. Develop a user-defined function that calculates the total
manufacturing cost for a product over a specified range of
years, using a subquery to retrieve the necessary data.*/	

CREATE FUNCTION dbo.CalculateTotalManufacturingCost
(
    @ProductCode VARCHAR(50),
    @StartYear INT,
    @EndYear INT
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @TotalCost DECIMAL(18,2);

    SELECT @TotalCost = SUM(manufacturing_cost)
    FROM fact_manufacturing_cost
    WHERE product_code = @ProductCode
      AND cost_year BETWEEN @StartYear AND @EndYear;

    RETURN ISNULL(@TotalCost, 0);
END;


/*8. Design a stored procedure to insert new records into the
sales table and use a trigger to enforce constraints on the
quantity sold, ensuring it doesn't exceed the available
inventory.*/

CREATE PROCEDURE dbo.InsertSalesRecord
    @ProductCode VARCHAR(50),
    @CustomerCode VARCHAR(50),
    @SoldQuantity INT,
    @SaleDate DATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO fact_sales_monthly (product_code, customer_code, sold_quantity, date)
    VALUES (@ProductCode, @CustomerCode, @SoldQuantity, @SaleDate);
END;
GO

CREATE TRIGGER trg_CheckInventoryBeforeInsert
ON fact_sales_monthly
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN inventory inv ON i.product_code = inv.product_code
        WHERE i.sold_quantity > inv.available_quantity
    )
    BEGIN
        RAISERROR('Sold quantity exceeds available inventory. Insert operation aborted.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    INSERT INTO fact_sales_monthly (product_code, customer_code, sold_quantity, date)
    SELECT product_code, customer_code, sold_quantity, date
    FROM inserted;
END;
GO



/*9. Apply the LEAD or LAG function to compare monthly
sales quantities of a product with the previous month's
sales.*/

WITH MonthlySales AS (
    SELECT 
        YEAR([date]) AS fiscal_year,  
        MONTH([date]) AS month,   
        product_code,
        SUM(sold_quantity) AS current_month_sales
    FROM fact_sales_monthly
    WHERE product_code = 'A0118150101'
    GROUP BY YEAR([date]), MONTH([date]), product_code
)
SELECT 
    fiscal_year,
    month,
    product_code,
    current_month_sales,
    LAG(current_month_sales, 1) OVER (
        PARTITION BY product_code, fiscal_year 
        ORDER BY month
    ) AS previous_month_sales,
    current_month_sales - LAG(current_month_sales, 1) OVER (
        PARTITION BY product_code, fiscal_year 
        ORDER BY month
    ) AS sales_difference
FROM MonthlySales
ORDER BY fiscal_year, month;




/*10. Create a query to identify the top-selling products in
each market based on their total sales quantity, utilizing
subqueries and window functions.*/

WITH ProductSalesByMarket AS (
    SELECT 
        dc.market,
        fsm.product_code,
        SUM(fsm.sold_quantity) AS total_quantity_sold,
        ROW_NUMBER() OVER (PARTITION BY dc.market ORDER BY SUM(fsm.sold_quantity) DESC) AS sales_rank
    FROM fact_sales_monthly fsm
    JOIN dim_customer dc ON fsm.customer_code = dc.customer_code
    GROUP BY dc.market, fsm.product_code
)
SELECT 
    market,
    product_code,
    total_quantity_sold
FROM ProductSalesByMarket
WHERE sales_rank = 1
ORDER BY market;


/*11. Develop a user-defined function to calculate the total
freight cost for a product based on its market and fiscal
year. Then, integrate this function into a stored procedure to
update the overall cost.*/

CREATE FUNCTION fn_TotalFreightCost
(
    @Market VARCHAR(45),
    @FiscalYear INT
)
RETURNS DECIMAL(15,4)
AS
BEGIN
    DECLARE @TotalFreightCost DECIMAL(15,4);

    SELECT 
        @TotalFreightCost = ISNULL(SUM(freight_pct + other_cost_pct), 0)
    FROM fact_freight_cost
    WHERE market = @Market
      AND fiscal_year = @FiscalYear;

    RETURN @TotalFreightCost;
END;
GO

/*12. Write a trigger that automatically updates the
inventory count in the product table whenever a new sale is
recorded, utilizing inbuilt functions to perform the
calculation.*/

CREATE TRIGGER trg_UpdateInventory_AfterSale
ON fact_sales_monthly
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent negative stock
    IF EXISTS (
        SELECT 1
        FROM dim_product dp
        INNER JOIN inserted i ON dp.product_code = i.product_code
        WHERE dp.inventory_count - i.sold_quantity < 0
    )
    BEGIN
        RAISERROR('Insufficient inventory for this sale. Transaction cancelled.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- Reduce inventory
    UPDATE dp
    SET dp.inventory_count = dp.inventory_count - i.sold_quantity
    FROM dim_product dp
    INNER JOIN inserted i ON dp.product_code = i.product_code;

    PRINT 'Inventory successfully updated after sale.';
END;
GO



SELECT product_code, inventory_count
FROM dim_product
WHERE product_code = 'A1919150403';




/*13. Implement a trigger to enforce referential integrity,
ensuring that only products listed in the product table can be
added to the sales table, utilizing subqueries to validate the
data.*/

CREATE TRIGGER trg_Enforce_Product_Integrity
ON fact_sales_monthly
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Check if any product_code in inserted rows doesn't exist in dim_product
    IF EXISTS (
        SELECT 1
        FROM inserted i
        WHERE i.product_code NOT IN (
            SELECT dp.product_code FROM dim_product dp
        )
    )
    BEGIN
        RAISERROR('Product not found in dim_product table. Insert operation cancelled.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    PRINT 'Referential integrity verified: All products exist in dim_product.';
END;
GO


/*14. Design a stored procedure to generate a report showing
the month-over-month growth rate of sales for each
product, using window functions to calculate the percentage
change.*/

CREATE PROCEDURE sp_Monthly_Sales_Growth_Report
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        product_code,
        YEAR(date) AS fiscal_year,
        MONTH(date) AS month,
        SUM(sold_quantity) AS total_sold_quantity,

        -- Calculate previous month sales using LAG
        LAG(SUM(sold_quantity)) OVER (
            PARTITION BY product_code, YEAR(date)
            ORDER BY MONTH(date)
        ) AS prev_month_sales,

        -- Calculate month-over-month growth rate
        CASE 
            WHEN LAG(SUM(sold_quantity)) OVER (
                    PARTITION BY product_code, YEAR(date)
                    ORDER BY MONTH(date)
                ) = 0 THEN NULL
            ELSE 
                ROUND(
                    (
                        (SUM(sold_quantity) - 
                         LAG(SUM(sold_quantity)) OVER (
                             PARTITION BY product_code, YEAR(date)
                             ORDER BY MONTH(date)
                         )
                        ) * 100.0
                    ) / NULLIF(LAG(SUM(sold_quantity)) OVER (
                                 PARTITION BY product_code, YEAR(date)
                                 ORDER BY MONTH(date)
                             ), 0),
                    2
                )
        END AS month_over_month_growth_pct

    FROM fact_sales_monthly
    GROUP BY product_code, YEAR(date), MONTH(date)
    ORDER BY product_code, fiscal_year, month;
END;
GO


/*15. Develop a user-defined function to calculate the
average discount percentage given to customers for a
specific product, utilizing inbuilt functions to aggregate and
analyze the data.*/

CREATE FUNCTION fn_Avg_Discount_Percentage
(
    @ProductCode VARCHAR(45)
)
RETURNS DECIMAL(10,4)
AS
BEGIN
    DECLARE @AvgDiscount DECIMAL(10,4);

    SELECT 
        @AvgDiscount = AVG(discounts_pct)
    FROM fact_post_invoice_deductions
    WHERE product_code = @ProductCode;

    RETURN @AvgDiscount;
END;
GO


/*16. Write a query to identify the customers who made the
highest total purchases in each region, using subqueries and
window functions to perform the analysis*/

SELECT 
    region,
    customer_code,
    customer,
    total_purchases
FROM (
    SELECT 
        dc.region,
        dc.customer_code,
        dc.customer,
        SUM(fsm.sold_quantity) AS total_purchases,
        RANK() OVER (PARTITION BY dc.region ORDER BY SUM(fsm.sold_quantity) DESC) AS rank_in_region
    FROM fact_sales_monthly fsm
    INNER JOIN dim_customer dc 
        ON fsm.customer_code = dc.customer_code
    GROUP BY dc.region, dc.customer_code, dc.customer
) ranked_customers
WHERE rank_in_region = 1
ORDER BY region;


/*17. Create a stored procedure to calculate the total revenue
generated from sales for a given period, using inbuilt
functions to handle date manipulation and aggregation.*/

CREATE PROCEDURE sp_Total_Revenue_By_Period
(
    @StartDate DATE,
    @EndDate DATE
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        SUM(fsm.sold_quantity * fgp.gross_price) AS Total_Revenue,
        MIN(fsm.date) AS Period_Start,
        MAX(fsm.date) AS Period_End
    FROM fact_sales_monthly fsm
    INNER JOIN fact_gross_price fgp 
        ON fsm.product_code = fgp.product_code
           AND YEAR(fsm.date) = fgp.fiscal_year
    WHERE fsm.date BETWEEN @StartDate AND @EndDate;
END;
GO



/*18. Implement a trigger to automatically update the
forecasted quantity in the forecast table whenever a new
product is added to the product table, utilizing a userdefined function to calculate the forecast.*/

CREATE FUNCTION fn_CalculateForecastQuantity
(
    @ProductCode NVARCHAR(50)
)
RETURNS INT
AS
BEGIN
    DECLARE @ForecastQuantity INT;

    -- Calculate average sales of the product as a simple forecast
    SELECT @ForecastQuantity = 
        COALESCE(AVG(sold_quantity), 100)  -- default forecast = 100 if no history
    FROM fact_sales_monthly
    WHERE product_code = @ProductCode;

    RETURN @ForecastQuantity;
END;
GO


/*19. Develop a trigger to identify outliers in the monthly
sales data and flag them for further investigation, leveraging
window functions to detect deviations from the expected
sales patterns.*/

CREATE TRIGGER trg_FlagOutliers_AfterSalesInsert
ON fact_sales_monthly
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    ;WITH SalesStats AS (
        SELECT 
            fsm.product_code,
            AVG(fsm.sold_quantity * 1.0) OVER (PARTITION BY fsm.product_code) AS avg_qty,
            STDEV(fsm.sold_quantity * 1.0) OVER (PARTITION BY fsm.product_code) AS std_qty
        FROM fact_sales_monthly fsm
    )
    INSERT INTO sales_outlier_log (product_code, sale_date, sold_quantity, avg_quantity, std_dev, deviation, flag_reason)
    SELECT 
        i.product_code,
        i.date,
        i.sold_quantity,
        s.avg_qty,
        s.std_qty,
        ABS(i.sold_quantity - s.avg_qty) AS deviation,
        CASE 
            WHEN i.sold_quantity > s.avg_qty + (2 * s.std_qty) THEN 'Above normal range'
            WHEN i.sold_quantity < s.avg_qty - (2 * s.std_qty) THEN 'Below normal range'
        END AS flag_reason
    FROM inserted i
    INNER JOIN SalesStats s
        ON i.product_code = s.product_code
    WHERE 
        (i.sold_quantity > s.avg_qty + (2 * s.std_qty))
        OR (i.sold_quantity < s.avg_qty - (2 * s.std_qty));
END;
GO





/*20. Write a query to retrieve the products with the highest
average gross price across all fiscal years, using subqueries
and inbuilt functions to perform the analysis*/

SELECT 
    p.product_code,
    p.product,
    ROUND(AVG(gp.gross_price), 2) AS avg_gross_price
FROM fact_gross_price gp
INNER JOIN dim_product p 
    ON gp.product_code = p.product_code
GROUP BY p.product_code, p.product
HAVING AVG(gp.gross_price) = (
    SELECT MAX(avg_price)
    FROM (
        SELECT AVG(gross_price) AS avg_price
        FROM fact_gross_price
        GROUP BY product_code
    ) AS subquery
)
ORDER BY avg_gross_price DESC;


/*Task-6



Aanalyze the monthly forecast accuracy for a specific product
over multiple fiscal years.*/


---Question:

/*Write a SQL query that calculates the forecast accuracy for a
given product over different fiscal years.*/

SELECT 
    f.product_code,
    f.fiscal_year,
    ROUND(AVG(ABS(f.forecast_quantity - s.sold_quantity) / NULLIF(s.sold_quantity, 0)) * 100, 2) AS forecast_error_percentage,
    ROUND(100 - (AVG(ABS(f.forecast_quantity - s.sold_quantity) / NULLIF(s.sold_quantity, 0)) * 100), 2) AS forecast_accuracy_percentage
FROM fact_forecast_monthly f
JOIN fact_sales_monthly s 
    ON f.product_code = s.product_code
    AND f.customer_code = s.customer_code
    AND f.date = s.date
WHERE f.product_code = 'A0118150101'   -- 🔹 Replace with any product code you want to analyze
GROUP BY f.product_code, f.fiscal_year
ORDER BY f.fiscal_year;


/*Utilize Pivot table functionality to present the forecast quantity
and actual sold quantity side by side for each month within a
fiscal year.*/

SELECT 
    f.fiscal_year,
    DATENAME(MONTH, f.date) AS Month_Name,
    SUM(f.forecast_quantity) AS Total_Forecast_Quantity,
    SUM(s.sold_quantity) AS Total_Actual_Sold_Quantity
FROM fact_forecast_monthly f
JOIN fact_sales_monthly s 
    ON f.product_code = s.product_code
    AND f.customer_code = s.customer_code
    AND f.date = s.date
WHERE f.product_code = 'A0118150101' 
GROUP BY f.fiscal_year, DATENAME(MONTH, f.date), MONTH(f.date)
ORDER BY f.fiscal_year, MONTH(f.date);




--Calculate forecast accuracy as the percentage of actual sold
--quantity compared to forecast quantity.
SELECT 
    f.fiscal_year,
    DATENAME(MONTH, f.date) AS Month_Name,
    SUM(f.forecast_quantity) AS Total_Forecast_Quantity,
    SUM(s.sold_quantity) AS Total_Actual_Sold_Quantity,
    ROUND(
        (SUM(s.sold_quantity) * 100.0) / NULLIF(SUM(f.forecast_quantity), 0),
        2
    ) AS Forecast_Accuracy_Percentage
FROM fact_forecast_monthly f
JOIN fact_sales_monthly s 
    ON f.product_code = s.product_code
    AND f.customer_code = s.customer_code
    AND f.date = s.date
WHERE f.product_code = 'A0118150101' 
GROUP BY f.fiscal_year, DATENAME(MONTH, f.date), MONTH(f.date)
ORDER BY f.fiscal_year, MONTH(f.date);



--Interpret the results to identify months with high or low forecast
--accuracy and provide possible reasons for the discrepancies.
SELECT 
    f.fiscal_year,
    DATENAME(MONTH, f.date) AS Month_Name,
    SUM(f.forecast_quantity) AS Total_Forecast_Quantity,
    SUM(s.sold_quantity) AS Total_Actual_Sold_Quantity,
    ROUND(
        (SUM(s.sold_quantity) * 100.0) / NULLIF(SUM(f.forecast_quantity), 0),
        2
    ) AS Forecast_Accuracy_Percentage,
    CASE
        WHEN (SUM(s.sold_quantity) * 100.0) / NULLIF(SUM(f.forecast_quantity), 0) BETWEEN 95 AND 105 
            THEN 'Accurate Forecast'
        WHEN (SUM(s.sold_quantity) * 100.0) / NULLIF(SUM(f.forecast_quantity), 0) > 105 
            THEN 'Under-Forecasted (Actual > Forecast)'
        WHEN (SUM(s.sold_quantity) * 100.0) / NULLIF(SUM(f.forecast_quantity), 0) < 95 
            THEN 'Over-Forecasted (Actual < Forecast)'
        ELSE 'No Data'
    END AS Forecast_Interpretation
FROM fact_forecast_monthly f
JOIN fact_sales_monthly s 
    ON f.product_code = s.product_code
    AND f.customer_code = s.customer_code
    AND f.date = s.date
WHERE f.product_code = 'A0118150101' 
GROUP BY f.fiscal_year, DATENAME(MONTH, f.date), MONTH(f.date)
ORDER BY f.fiscal_year, MONTH(f.date);



--Include considerations for handling missing or incomplete data
--in the analysis.

SELECT 
    f.fiscal_year,
    DATENAME(MONTH, f.date) AS Month_Name,

    -- Handle NULLs in aggregation
    SUM(ISNULL(f.forecast_quantity, 0)) AS Total_Forecast_Quantity,
    SUM(ISNULL(s.sold_quantity, 0)) AS Total_Actual_Sold_Quantity,

    -- Forecast accuracy % (avoid divide-by-zero)
    CASE 
        WHEN SUM(ISNULL(f.forecast_quantity, 0)) = 0 THEN NULL
        ELSE ROUND(
            (SUM(ISNULL(s.sold_quantity, 0)) * 100.0) / NULLIF(SUM(ISNULL(f.forecast_quantity, 0)), 0),
            2
        )
    END AS Forecast_Accuracy_Percentage,

    -- Interpretation of forecast accuracy
    CASE
        WHEN SUM(ISNULL(f.forecast_quantity, 0)) = 0 AND SUM(ISNULL(s.sold_quantity, 0)) = 0 THEN 'No Data'
        WHEN SUM(ISNULL(f.forecast_quantity, 0)) = 0 THEN 'Missing Forecast Data'
        WHEN SUM(ISNULL(s.sold_quantity, 0)) = 0 THEN 'Missing Sales Data'
        WHEN (SUM(ISNULL(s.sold_quantity, 0)) * 100.0) / NULLIF(SUM(ISNULL(f.forecast_quantity, 0)), 0) BETWEEN 95 AND 105 
            THEN 'Accurate Forecast'
        WHEN (SUM(ISNULL(s.sold_quantity, 0)) * 100.0) / NULLIF(SUM(ISNULL(f.forecast_quantity, 0)), 0) > 105 
            THEN 'Under-Forecasted (Actual > Forecast)'
        WHEN (SUM(ISNULL(s.sold_quantity, 0)) * 100.0) / NULLIF(SUM(ISNULL(f.forecast_quantity, 0)), 0) < 95 
            THEN 'Over-Forecasted (Actual < Forecast)'
        ELSE 'Data Incomplete'
    END AS Forecast_Interpretation

FROM fact_forecast_monthly f
LEFT JOIN fact_sales_monthly s 
    ON f.product_code = s.product_code
    AND f.customer_code = s.customer_code
    AND f.date = s.date

WHERE f.product_code = 'A0118150101'   
GROUP BY f.fiscal_year, DATENAME(MONTH, f.date), MONTH(f.date)
ORDER BY f.fiscal_year, MONTH(f.date);
