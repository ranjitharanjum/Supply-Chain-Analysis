# Task 1 – View available tables
USE project_supply_chain_data;
SHOW TABLES;

# Task 2 – View the main table structure
DESCRIBE supply_chain_data;

# Task 3 – Inspect the second table
DESCRIBE Supplier_Performance;

# Task 4 – View sample records from the main table
SELECT * FROM supply_chain_data LIMIT 10;

# Task 5 – View sample records from Supplier_Performance
SELECT * FROM Supplier_Performance LIMIT 10;

# Task 6 – Count total records in both tables
SELECT
    (SELECT COUNT(*) FROM supply_chain_data) AS Main_Table_Records,
    (SELECT COUNT(*) FROM Supplier_Performance) AS Supplier_Table_Records;
    
# Task 7 – Check missing values in the main table
SELECT
    COUNT(*) AS Total_Records,
    SUM(`Product type` IS NULL) AS Missing_Product_Type,
    SUM(SKU IS NULL) AS Missing_SKU,
    SUM(Price IS NULL) AS Missing_Price,
    SUM(Availability IS NULL) AS Missing_Availability,
    SUM(`Number of products sold` IS NULL) AS Missing_Products_Sold,
    SUM(`Revenue generated` IS NULL) AS Missing_Revenue,
    SUM(`Customer demographics` IS NULL) AS Missing_Demographics,
    SUM(`Stock levels` IS NULL) AS Missing_Stock,
    SUM(`Lead times` IS NULL) AS Missing_Lead_Times,
    SUM(`Order quantities` IS NULL) AS Missing_Order_Quantities,
    SUM(`Shipping times` IS NULL) AS Missing_Shipping_Times,
    SUM(`Shipping carriers` IS NULL) AS Missing_Carriers,
    SUM(`Shipping costs` IS NULL) AS Missing_Shipping_Costs,
    SUM(`Supplier name` IS NULL) AS Missing_Suppliers,
    SUM(Location IS NULL) AS Missing_Location,
    SUM(`Lead time` IS NULL) AS Missing_Lead_Time,
    SUM(`Production volumes` IS NULL) AS Missing_Production,
    SUM(`Manufacturing lead time` IS NULL) AS Missing_Manufacturing_Lead_Time,
    SUM(`Manufacturing costs` IS NULL) AS Missing_Manufacturing_Costs,
    SUM(`Inspection results` IS NULL) AS Missing_Inspection,
    SUM(`Defect rates` IS NULL) AS Missing_Defect_Rates,
    SUM(`Transportation modes` IS NULL) AS Missing_Transportation,
    SUM(Routes IS NULL) AS Missing_Routes,
    SUM(Costs IS NULL) AS Missing_Costs
FROM supply_chain_data;

# Task 8 – Check duplicate SKUs
SELECT
    SKU,
    COUNT(*) AS Duplicate_Count
FROM supply_chain_data
GROUP BY SKU
HAVING COUNT(*) > 1;

# Task 9 – Check duplicate records in the main table
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT
        CONCAT_WS('|',
            `Product type`, SKU, Price, Availability,
            `Number of products sold`, `Revenue generated`,
            `Customer demographics`, `Stock levels`,
            `Lead times`, `Order quantities`, `Shipping times`,
            `Shipping carriers`, `Shipping costs`,
            `Supplier name`, Location, `Lead time`,
            `Production volumes`, `Manufacturing lead time`,
            `Manufacturing costs`, `Inspection results`,
            `Defect rates`, `Transportation modes`, Routes, Costs
        )
    ) AS Unique_Records
FROM supply_chain_data;

# Task 10 – Check Unknown and empty values
SELECT
    `Customer demographics` AS Demographic,
    COUNT(*) AS Record_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM supply_chain_data),
        2
    ) AS Percentage
FROM supply_chain_data
GROUP BY `Customer demographics`;

# Task 11 – Check empty or blank values
SELECT
    SUM(TRIM(`Product type`) = '') AS Blank_Product_Type,
    SUM(TRIM(SKU) = '') AS Blank_SKU,
    SUM(TRIM(`Customer demographics`) = '') AS Blank_Demographics,
    SUM(TRIM(`Shipping carriers`) = '') AS Blank_Carriers,
    SUM(TRIM(`Supplier name`) = '') AS Blank_Suppliers,
    SUM(TRIM(Location) = '') AS Blank_Locations,
    SUM(TRIM(`Inspection results`) = '') AS Blank_Inspection,
    SUM(TRIM(`Transportation modes`) = '') AS Blank_Transportation,
    SUM(TRIM(Routes) = '') AS Blank_Routes
FROM supply_chain_data;

# Task 12 – Check distinct category values
SELECT DISTINCT `Product type`
FROM supply_chain_data
ORDER BY `Product type`;

# Task 13 – Check distinct supplier names
SELECT DISTINCT `Supplier name`
FROM supply_chain_data
ORDER BY `Supplier name`;

# Task 14 – Check inspection result categories
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM supply_chain_data),
        2
    ) AS Percentage
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Record_Count DESC;

# Task 15 – Check transportation modes
SELECT
    `Transportation modes`,
    COUNT(*) AS Record_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM supply_chain_data),
        2
    ) AS Percentage
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Record_Count DESC;

# Task 16 – Check shipping carrier distribution
SELECT
    `Shipping carriers`,
    COUNT(*) AS Record_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM supply_chain_data),
        2
    ) AS Percentage
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY Record_Count DESC;

# Task 17 – Check location distribution
SELECT
    Location,
    COUNT(*) AS Record_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM supply_chain_data),
        2
    ) AS Percentage
FROM supply_chain_data
GROUP BY Location
ORDER BY Record_Count DESC;

# Task 18 – Check route distribution
SELECT
    Routes,
    COUNT(*) AS Record_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM supply_chain_data),
        2
    ) AS Percentage
FROM supply_chain_data
GROUP BY Routes
ORDER BY Record_Count DESC;

# Task 19 – Check product type distribution
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM supply_chain_data),
        2
    ) AS Percentage
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Record_Count DESC;

# Task 20 – Check inspection results by product type
SELECT
    `Product type`,
    `Inspection results`,
    COUNT(*) AS Record_Count
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Inspection results`
ORDER BY
    `Product type`,
    Record_Count DESC;
    
# Task 21 – Calculate inspection outcome percentages by product type
SELECT
    s.`Product type`,
    s.`Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(
        COUNT(*) * 100.0 / totals.Category_Total,
        2
    ) AS Percentage
FROM supply_chain_data s
JOIN (
    SELECT
        `Product type`,
        COUNT(*) AS Category_Total
    FROM supply_chain_data
    GROUP BY `Product type`
) totals
    ON s.`Product type` = totals.`Product type`
GROUP BY
    s.`Product type`,
    s.`Inspection results`,
    totals.Category_Total
ORDER BY
    s.`Product type`,
    s.`Inspection results`;
    
# Task 22 – Analyse defect rates by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(MIN(`Defect rates`), 2) AS Minimum_Defect_Rate,
    ROUND(MAX(`Defect rates`), 2) AS Maximum_Defect_Rate
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Defect_Rate DESC;

# Task 23 – Analyse defect rates by inspection result
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(MIN(`Defect rates`), 2) AS Minimum_Defect_Rate,
    ROUND(MAX(`Defect rates`), 2) AS Maximum_Defect_Rate
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Average_Defect_Rate DESC;

# Task 24 – Analyse average defect rate by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(MIN(`Defect rates`), 2) AS Minimum_Defect_Rate,
    ROUND(MAX(`Defect rates`), 2) AS Maximum_Defect_Rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Defect_Rate DESC;

# Task 25 – Analyse average lead time by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Time,
    MIN(`Lead times`) AS Minimum_Lead_Time,
    MAX(`Lead times`) AS Maximum_Lead_Time
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Lead_Time DESC;

# Task 26 – Compare lead time and defect rate by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Time,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Defect_Rate DESC;

# Task 27 – Analyse shipping time by transportation mode
SELECT
    `Transportation modes`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    MIN(`Shipping times`) AS Minimum_Shipping_Time,
    MAX(`Shipping times`) AS Maximum_Shipping_Time
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Average_Shipping_Time;

# Task 28 – Analyse average shipping cost by transportation mode
SELECT
    `Transportation modes`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(MIN(`Shipping costs`), 2) AS Minimum_Shipping_Cost,
    ROUND(MAX(`Shipping costs`), 2) AS Maximum_Shipping_Cost
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Average_Shipping_Cost;

# Task 29 – Analyse shipping carrier performance
SELECT
    `Shipping carriers`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY Average_Shipping_Time;

# Task 30 – Analyse shipping carrier inspection outcomes
SELECT
    `Shipping carriers`,
    `Inspection results`,
    COUNT(*) AS Record_Count
FROM supply_chain_data
GROUP BY
    `Shipping carriers`,
    `Inspection results`
ORDER BY
    `Shipping carriers`,
    `Inspection results`;
    
# Task 31 – Compare inspection outcome percentages by carrier
SELECT
    c.`Shipping carriers`,
    c.`Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(
        COUNT(*) * 100.0 / totals.Carrier_Total,
        2
    ) AS Percentage
FROM supply_chain_data c
JOIN (
    SELECT
        `Shipping carriers`,
        COUNT(*) AS Carrier_Total
    FROM supply_chain_data
    GROUP BY `Shipping carriers`
) totals
    ON c.`Shipping carriers` = totals.`Shipping carriers`
GROUP BY
    c.`Shipping carriers`,
    c.`Inspection results`,
    totals.Carrier_Total
ORDER BY
    c.`Shipping carriers`,
    c.`Inspection results`;
    
# Task 32 – Analyse order quantities by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Order quantities`), 2) AS Average_Order_Quantity,
    MIN(`Order quantities`) AS Minimum_Order_Quantity,
    MAX(`Order quantities`) AS Maximum_Order_Quantity,
    SUM(`Order quantities`) AS Total_Order_Quantity
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Order_Quantity DESC;

# Task 33 – Analyse revenue by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue,
    ROUND(MIN(`Revenue generated`), 2) AS Minimum_Revenue,
    ROUND(MAX(`Revenue generated`), 2) AS Maximum_Revenue
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Revenue DESC;

# Task 34 – Analyse products sold by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    SUM(`Number of products sold`) AS Total_Products_Sold,
    ROUND(AVG(`Number of products sold`), 2) AS Average_Products_Sold,
    MIN(`Number of products sold`) AS Minimum_Products_Sold,
    MAX(`Number of products sold`) AS Maximum_Products_Sold
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Products_Sold DESC;

# Task 35 – Analyse stock levels by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    SUM(`Stock levels`) AS Total_Stock,
    ROUND(AVG(`Stock levels`), 2) AS Average_Stock,
    MIN(`Stock levels`) AS Minimum_Stock,
    MAX(`Stock levels`) AS Maximum_Stock
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Stock DESC;

# Task 36 – Analyse availability by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    SUM(`Availability`) AS Total_Availability,
    ROUND(AVG(`Availability`), 2) AS Average_Availability,
    MIN(`Availability`) AS Minimum_Availability,
    MAX(`Availability`) AS Maximum_Availability
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Availability DESC;

# Task 37 – Analyse production volumes by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    SUM(`Production volumes`) AS Total_Production_Volume,
    ROUND(AVG(`Production volumes`), 2) AS Average_Production_Volume,
    MIN(`Production volumes`) AS Minimum_Production_Volume,
    MAX(`Production volumes`) AS Maximum_Production_Volume
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Production_Volume DESC;

# Task 38 – Analyse manufacturing costs by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Manufacturing costs`), 2) AS Total_Manufacturing_Cost,
    ROUND(AVG(`Manufacturing costs`), 2) AS Average_Manufacturing_Cost,
    ROUND(MIN(`Manufacturing costs`), 2) AS Minimum_Manufacturing_Cost,
    ROUND(MAX(`Manufacturing costs`), 2) AS Maximum_Manufacturing_Cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Manufacturing_Cost DESC;
    
# Task 39 – Analyse manufacturing lead time by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Manufacturing lead time`), 2) AS Average_Manufacturing_Lead_Time,
    MIN(`Manufacturing lead time`) AS Minimum_Lead_Time,
    MAX(`Manufacturing lead time`) AS Maximum_Lead_Time
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Manufacturing_Lead_Time DESC;

# Task 40 – Compare production volume and manufacturing lead time
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Production volumes`), 2) AS Average_Production_Volume,
    ROUND(AVG(`Manufacturing lead time`), 2) AS Average_Manufacturing_Lead_Time,
    ROUND(AVG(`Manufacturing costs`), 2) AS Average_Manufacturing_Cost,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Manufacturing_Lead_Time DESC;

# Task 41 – Analyse shipping costs by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(MIN(`Shipping costs`), 2) AS Minimum_Shipping_Cost,
    ROUND(MAX(`Shipping costs`), 2) AS Maximum_Shipping_Cost
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Shipping_Cost DESC;

# Task 42 – Analyse transportation mode distribution by supplier
SELECT
    `Supplier name`,
    `Transportation modes`,
    COUNT(*) AS Record_Count
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Transportation modes`
ORDER BY
    `Supplier name`,
    Record_Count DESC;
    
# Task 43 – Analyse average shipping time by supplier and transportation mode
SELECT
    `Supplier name`,
    `Transportation modes`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Transportation modes`
ORDER BY
    `Supplier name`,
    Average_Shipping_Time;

# Task 44 – Analyse revenue by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Total_Revenue DESC;    

# Task 45 – Compare supplier revenue, defect rate and lead time
SELECT
    `Supplier name`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Total_Revenue DESC;

# Task 46 – Analyse revenue by transportation mode
SELECT
    `Transportation modes`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Total_Revenue DESC;

# Task 47 – Compare revenue, shipping time and shipping cost by transportation mode
SELECT
    `Transportation modes`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Total_Revenue DESC;

# Task 48 – Analyse revenue by shipping carrier
SELECT
    `Shipping carriers`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY Total_Revenue DESC;

# Task 49 – Compare carrier revenue, shipping time, shipping cost and inspection outcomes
SELECT
    `Shipping carriers`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY Total_Revenue DESC;

# Task 50 – Analyse revenue by supplier location
SELECT
    `Location`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue
FROM supply_chain_data
GROUP BY `Location`
ORDER BY Total_Revenue DESC;

# Task 51 – Analyse average lead time by supplier location
SELECT
    `Location`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Time,
    MIN(`Lead times`) AS Minimum_Lead_Time,
    MAX(`Lead times`) AS Maximum_Lead_Time
FROM supply_chain_data
GROUP BY `Location`
ORDER BY Average_Lead_Time DESC;

# Task 52 – Analyse shipping costs by supplier location
SELECT
    `Location`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(MIN(`Shipping costs`), 2) AS Minimum_Shipping_Cost,
    ROUND(MAX(`Shipping costs`), 2) AS Maximum_Shipping_Cost
FROM supply_chain_data
GROUP BY `Location`
ORDER BY Average_Shipping_Cost DESC;

# Task 53 – Compare supplier location performance
SELECT
    `Location`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate
FROM supply_chain_data
GROUP BY `Location`
ORDER BY Total_Revenue DESC;

# Task 54 – Analyse revenue by inspection result
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Total_Revenue DESC;

# Task 55 – Analyse revenue by inspection result and product type
SELECT
    `Product type`,
    `Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Inspection results`
ORDER BY
    `Product type`,
    Total_Revenue DESC;
    
# Task 56 – Analyse order quantities by inspection result
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    SUM(`Order quantities`) AS Total_Order_Quantity,
    ROUND(AVG(`Order quantities`), 2) AS Average_Order_Quantity
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Total_Order_Quantity DESC;

# Task 57 – Analyse products sold by inspection result
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    SUM(`Number of products sold`) AS Total_Products_Sold,
    ROUND(AVG(`Number of products sold`), 2) AS Average_Products_Sold
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Total_Products_Sold DESC;

# Task 58 – Analyse stock levels by inspection result
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    SUM(`Stock levels`) AS Total_Stock,
    ROUND(AVG(`Stock levels`), 2) AS Average_Stock,
    MIN(`Stock levels`) AS Minimum_Stock,
    MAX(`Stock levels`) AS Maximum_Stock
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Average_Stock DESC;

# Task 59 – Analyse production volume by inspection result
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    SUM(`Production volumes`) AS Total_Production_Volume,
    ROUND(AVG(`Production volumes`), 2) AS Average_Production_Volume
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Total_Production_Volume DESC;

# Task 60 – Analyse manufacturing costs by inspection result
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(SUM(`Manufacturing costs`), 2) AS Total_Manufacturing_Cost,
    ROUND(AVG(`Manufacturing costs`), 2) AS Average_Manufacturing_Cost
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Total_Manufacturing_Cost DESC;

# Task 61 – Analyse manufacturing lead time by inspection result
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Manufacturing lead time`), 2) AS Average_Manufacturing_Lead_Time,
    MIN(`Manufacturing lead time`) AS Minimum_Lead_Time,
    MAX(`Manufacturing lead time`) AS Maximum_Lead_Time
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Average_Manufacturing_Lead_Time DESC;

# Task 62 – Compare inspection outcomes with defect rate and manufacturing lead time
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(AVG(`Manufacturing lead time`), 2) AS Average_Manufacturing_Lead_Time,
    ROUND(AVG(`Manufacturing costs`), 2) AS Average_Manufacturing_Cost
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Average_Defect_Rate DESC;

# Task 63 – Analyse the Lead time column
SELECT
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Lead time`), 2) AS Average_Lead_Time,
    MIN(`Lead time`) AS Minimum_Lead_Time,
    MAX(`Lead time`) AS Maximum_Lead_Time,
    SUM(`Lead time`) AS Total_Lead_Time
FROM supply_chain_data;

# Task 64 – Compare both lead-time columns
SELECT
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Times,
    ROUND(AVG(`Lead time`), 2) AS Average_Lead_Time,
    MIN(`Lead times`) AS Min_Lead_Times,
    MAX(`Lead times`) AS Max_Lead_Times,
    MIN(`Lead time`) AS Min_Lead_Time,
    MAX(`Lead time`) AS Max_Lead_Time
FROM supply_chain_data;

# Task 65 – Check whether the two lead-time columns have identical values
SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN `Lead times` = `Lead time` THEN 1
            ELSE 0
        END
    ) AS Matching_Records,
    SUM(
        CASE
            WHEN `Lead times` <> `Lead time` THEN 1
            ELSE 0
        END
    ) AS Different_Records
FROM supply_chain_data;

# Task 66 – Inspect the differences between both columns
SELECT
    SKU,
    `Supplier name`,
    `Lead times`,
    `Lead time`,
    (`Lead time` - `Lead times`) AS Lead_Time_Difference
FROM supply_chain_data
LIMIT 15;

# Task 67 – Compare both lead-time columns by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Times,
    ROUND(AVG(`Lead time`), 2) AS Average_Lead_Time,
    ROUND(AVG(`Lead time` - `Lead times`), 2) AS Average_Difference
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Difference DESC;

# Task 68 – Check the Costs column
SELECT
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Costs`), 2) AS Average_Cost,
    MIN(`Costs`) AS Minimum_Cost,
    MAX(`Costs`) AS Maximum_Cost,
    ROUND(SUM(`Costs`), 2) AS Total_Cost
FROM supply_chain_data;

# Task 69 – Compare costs by product type
SELECT
    `Product type`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Costs`), 2) AS Average_Cost,
    ROUND(MIN(`Costs`), 2) AS Minimum_Cost,
    ROUND(MAX(`Costs`), 2) AS Maximum_Cost,
    ROUND(SUM(`Costs`), 2) AS Total_Cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Cost DESC;

# Task 70 – Compare costs by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Costs`), 2) AS Average_Cost,
    ROUND(MIN(`Costs`), 2) AS Minimum_Cost,
    ROUND(MAX(`Costs`), 2) AS Maximum_Cost,
    ROUND(SUM(`Costs`), 2) AS Total_Cost
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Cost DESC;

# Task 71 – Compare costs by transportation mode
SELECT
    `Transportation modes`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Costs`), 2) AS Average_Cost,
    ROUND(MIN(`Costs`), 2) AS Minimum_Cost,
    ROUND(MAX(`Costs`), 2) AS Maximum_Cost,
    ROUND(SUM(`Costs`), 2) AS Total_Cost
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Average_Cost DESC;

# Task 72 – Compare costs by shipping carrier
SELECT
    `Shipping carriers`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Costs`), 2) AS Average_Cost,
    ROUND(MIN(`Costs`), 2) AS Minimum_Cost,
    ROUND(MAX(`Costs`), 2) AS Maximum_Cost,
    ROUND(SUM(`Costs`), 2) AS Total_Cost
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY Average_Cost DESC;

# Task 73 – Compare costs by supplier location
SELECT
    `Location`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Costs`), 2) AS Average_Cost,
    ROUND(MIN(`Costs`), 2) AS Minimum_Cost,
    ROUND(MAX(`Costs`), 2) AS Maximum_Cost,
    ROUND(SUM(`Costs`), 2) AS Total_Cost
FROM supply_chain_data
GROUP BY `Location`
ORDER BY Average_Cost DESC;

# Task 74 – Compare costs by inspection result
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Costs`), 2) AS Average_Cost,
    ROUND(MIN(`Costs`), 2) AS Minimum_Cost,
    ROUND(MAX(`Costs`), 2) AS Maximum_Cost,
    ROUND(SUM(`Costs`), 2) AS Total_Cost
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Average_Cost DESC;

# Task 75 – Compare Costs with Manufacturing costs
SELECT
    ROUND(AVG(`Costs`), 2) AS Average_Total_Cost,
    ROUND(AVG(`Manufacturing costs`), 2) AS Average_Manufacturing_Cost,
    ROUND(MIN(`Manufacturing costs`), 2) AS Minimum_Manufacturing_Cost,
    ROUND(MAX(`Manufacturing costs`), 2) AS Maximum_Manufacturing_Cost
FROM supply_chain_data;

# Task 76 – Check whether Costs and Manufacturing costs move together
SELECT
    ROUND(
        (
            AVG(`Costs` * `Manufacturing costs`)
            - AVG(`Costs`) * AVG(`Manufacturing costs`)
        )
        /
        (
            STDDEV_POP(`Costs`) * STDDEV_POP(`Manufacturing costs`)
        ),
        3
    ) AS Cost_Correlation
FROM supply_chain_data;

# Task 77 – Check the relationship between Price and Revenue generated
SELECT
    ROUND(
        (
            AVG(`Price` * `Revenue generated`)
            - AVG(`Price`) * AVG(`Revenue generated`)
        )
        /
        (
            STDDEV_POP(`Price`) * STDDEV_POP(`Revenue generated`)
        ),
        3
    ) AS Price_Revenue_Correlation
FROM supply_chain_data;

# Task 78 – Check the relationship between products sold and revenue
SELECT
    ROUND(
        (
            AVG(`Number of products sold` * `Revenue generated`)
            - AVG(`Number of products sold`) * AVG(`Revenue generated`)
        )
        /
        (
            STDDEV_POP(`Number of products sold`)
            * STDDEV_POP(`Revenue generated`)
        ),
        3
    ) AS Products_Sold_Revenue_Correlation
FROM supply_chain_data;

# Task 79 – Check the relationship between stock levels and availability
SELECT
    ROUND(
        (
            AVG(`Stock levels` * `Availability`)
            - AVG(`Stock levels`) * AVG(`Availability`)
        )
        /
        (
            STDDEV_POP(`Stock levels`)
            * STDDEV_POP(`Availability`)
        ),
        3
    ) AS Stock_Availability_Correlation
FROM supply_chain_data;

# Task 80 – Check the relationship between production volume and products sold
SELECT
    ROUND(
        (
            AVG(`Production volumes` * `Number of products sold`)
            - AVG(`Production volumes`) * AVG(`Number of products sold`)
        )
        /
        (
            STDDEV_POP(`Production volumes`)
            * STDDEV_POP(`Number of products sold`)
        ),
        3
    ) AS Production_Sales_Correlation
FROM supply_chain_data;

# Task 81 – Check the relationship between manufacturing lead time and defect rates
SELECT
    ROUND(
        (
            AVG(`Manufacturing lead time` * `Defect rates`)
            - AVG(`Manufacturing lead time`) * AVG(`Defect rates`)
        )
        /
        (
            STDDEV_POP(`Manufacturing lead time`)
            * STDDEV_POP(`Defect rates`)
        ),
        3
    ) AS Manufacturing_LeadTime_Defect_Correlation
FROM supply_chain_data;

# Task 82 – Check the relationship between shipping time and shipping costs
SELECT
    ROUND(
        (
            AVG(`Shipping times` * `Shipping costs`)
            - AVG(`Shipping times`) * AVG(`Shipping costs`)
        )
        /
        (
            STDDEV_POP(`Shipping times`)
            * STDDEV_POP(`Shipping costs`)
        ),
        3
    ) AS Shipping_Time_Cost_Correlation
FROM supply_chain_data;

# Task 83 – Check the relationship between order quantities and production volumes
SELECT
    ROUND(
        (
            AVG(`Order quantities` * `Production volumes`)
            - AVG(`Order quantities`) * AVG(`Production volumes`)
        )
        /
        (
            STDDEV_POP(`Order quantities`)
            * STDDEV_POP(`Production volumes`)
        ),
        3
    ) AS Order_Production_Correlation
FROM supply_chain_data;

# Task 84 – Check the relationship between defect rates and inspection results
SELECT
    `Inspection results`,
    COUNT(*) AS Record_Count,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(MIN(`Defect rates`), 2) AS Minimum_Defect_Rate,
    ROUND(MAX(`Defect rates`), 2) AS Maximum_Defect_Rate
FROM supply_chain_data
GROUP BY `Inspection results`
ORDER BY Average_Defect_Rate DESC;

# Task 85 – Check defect-rate distribution by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN `Inspection results` = 'Fail' THEN 1
        ELSE 0
    END) AS Failed_Inspections,
    ROUND(
        SUM(CASE
            WHEN `Inspection results` = 'Fail' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Failure_Percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Failure_Percentage DESC;

# Task 86 – Compare Pass, Fail and Pending percentages by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN `Inspection results` = 'Pass' THEN 1 ELSE 0 END) AS Pass_Count,
    ROUND(
        SUM(CASE WHEN `Inspection results` = 'Pass' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Pass_Percentage,
    SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END) AS Fail_Count,
    ROUND(
        SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Fail_Percentage,
    SUM(CASE WHEN `Inspection results` = 'Pending' THEN 1 ELSE 0 END) AS Pending_Count,
    ROUND(
        SUM(CASE WHEN `Inspection results` = 'Pending' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Pending_Percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Fail_Percentage DESC;

# Task 87 – Calculate completed inspection failure rates
SELECT
    `Supplier name`,
    SUM(CASE WHEN `Inspection results` = 'Pass' THEN 1 ELSE 0 END) AS Pass_Count,
    SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END) AS Fail_Count,
    SUM(CASE
        WHEN `Inspection results` IN ('Pass', 'Fail') THEN 1
        ELSE 0
    END) AS Completed_Inspections,
    ROUND(
        SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END)
        * 100.0 /
        NULLIF(
            SUM(CASE
                WHEN `Inspection results` IN ('Pass', 'Fail') THEN 1
                ELSE 0
            END), 0
        ),
        2
    ) AS Completed_Failure_Percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Completed_Failure_Percentage DESC;

# Task 88 – Compare supplier failure rates with average defect rates
SELECT
    `Supplier name`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    SUM(CASE
        WHEN `Inspection results` IN ('Pass', 'Fail') THEN 1
        ELSE 0
    END) AS Completed_Inspections,
    SUM(CASE
        WHEN `Inspection results` = 'Fail' THEN 1
        ELSE 0
    END) AS Failed_Inspections,
    ROUND(
        SUM(CASE
            WHEN `Inspection results` = 'Fail' THEN 1
            ELSE 0
        END) * 100.0 /
        NULLIF(
            SUM(CASE
                WHEN `Inspection results` IN ('Pass', 'Fail') THEN 1
                ELSE 0
            END), 0
        ),
        2
    ) AS Failure_Percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Failure_Percentage DESC;

# Task 89 – Identify suppliers with the highest pending inspection workload
SELECT
    `Supplier name`,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN `Inspection results` = 'Pending' THEN 1
        ELSE 0
    END) AS Pending_Inspections,
    ROUND(
        SUM(CASE
            WHEN `Inspection results` = 'Pending' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Pending_Percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Pending_Percentage DESC;

# Task 90 – Compare supplier inspection results with product types
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN `Inspection results` = 'Fail' THEN 1
        ELSE 0
    END) AS Failed_Inspections,
    ROUND(
        SUM(CASE
            WHEN `Inspection results` = 'Fail' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Failure_Percentage
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Supplier name`,
    Failure_Percentage DESC;
    
# Task 91 – Identify the product type with the most failed inspections
SELECT
    `Product type`,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN `Inspection results` = 'Fail' THEN 1
        ELSE 0
    END) AS Failed_Inspections,
    ROUND(
        SUM(CASE
            WHEN `Inspection results` = 'Fail' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Failure_Percentage
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Failure_Percentage DESC;

# Task 92 – Compare inspection outcomes by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN `Inspection results` = 'Pass' THEN 1
        ELSE 0
    END) AS Pass_Count,
    SUM(CASE
        WHEN `Inspection results` = 'Fail' THEN 1
        ELSE 0
    END) AS Fail_Count,
    SUM(CASE
        WHEN `Inspection results` = 'Pending' THEN 1
        ELSE 0
    END) AS Pending_Count
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Supplier name`,
    `Product type`;
    
# Task 93 – Compare defect rates by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(MIN(`Defect rates`), 2) AS Minimum_Defect_Rate,
    ROUND(MAX(`Defect rates`), 2) AS Maximum_Defect_Rate
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Supplier name`,
    Average_Defect_Rate DESC;
    
# Task 94 – Compare supplier-product combinations by revenue
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY Total_Revenue DESC;

# Task 95 – Compare supplier-product combinations by total cost
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(SUM(`Costs`), 2) AS Total_Cost,
    ROUND(AVG(`Costs`), 2) AS Average_Cost
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY Total_Cost DESC;

# Task 96 – Compare revenue and costs by supplier-product combination
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(SUM(`Costs`), 2) AS Total_Cost,
    ROUND(
        SUM(`Revenue generated`) / NULLIF(SUM(`Costs`), 0),
        2
    ) AS Revenue_to_Cost_Ratio
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY Revenue_to_Cost_Ratio DESC;

# Task 97 – Identify unusually high or low Costs values
SELECT
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Costs`), 2) AS Average_Cost,
    ROUND(STDDEV_POP(`Costs`), 2) AS Standard_Deviation,
    ROUND(AVG(`Costs`) - 2 * STDDEV_POP(`Costs`), 2) AS Lower_2SD,
    ROUND(AVG(`Costs`) + 2 * STDDEV_POP(`Costs`), 2) AS Upper_2SD,
    SUM(CASE
        WHEN `Costs` < (
            SELECT AVG(`Costs`) - 2 * STDDEV_POP(`Costs`)
            FROM supply_chain_data
        ) THEN 1 ELSE 0
    END) AS Below_Range,
    SUM(CASE
        WHEN `Costs` > (
            SELECT AVG(`Costs`) + 2 * STDDEV_POP(`Costs`)
            FROM supply_chain_data
        ) THEN 1 ELSE 0
    END) AS Above_Range
FROM supply_chain_data;

# Task 98 – Check outliers using the IQR method
SELECT
    ROUND(MIN(CASE WHEN row_num >= 25 THEN `Costs` END), 2) AS Q1,
    ROUND(MIN(CASE WHEN row_num >= 75 THEN `Costs` END), 2) AS Q3
FROM (
    SELECT
        `Costs`,
        @row_num := @row_num + 1 AS row_num
    FROM supply_chain_data,
         (SELECT @row_num := 0) AS r
    ORDER BY `Costs`
) AS ranked;

# Task 99 – Calculate lower and upper outlier boundaries
SELECT
    ROUND(312.57, 2) AS Q1,
    ROUND(762.46, 2) AS Q3,
    ROUND(762.46 - 312.57, 2) AS IQR,
    ROUND(312.57 - 1.5 * (762.46 - 312.57), 2) AS Lower_Bound,
    ROUND(762.46 + 1.5 * (762.46 - 312.57), 2) AS Upper_Bound;
    
# Task 100 – Count potential outliers
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN `Costs` < -362.27 THEN 1
        ELSE 0
    END) AS Lower_Outliers,
    SUM(CASE
        WHEN `Costs` > 1437.30 THEN 1
        ELSE 0
    END) AS Upper_Outliers
FROM supply_chain_data;

# Next: Task 101 – Check Price distribution
SELECT
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Price`), 2) AS Average_Price,
    ROUND(MIN(`Price`), 2) AS Minimum_Price,
    ROUND(MAX(`Price`), 2) AS Maximum_Price,
    ROUND(STDDEV_POP(`Price`), 2) AS Price_Std_Deviation
FROM supply_chain_data;

# Task 102 – Compare average price by product type
SELECT
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Price`), 2) AS Average_Price,
    ROUND(MIN(`Price`), 2) AS Minimum_Price,
    ROUND(MAX(`Price`), 2) AS Maximum_Price
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Average_Price DESC;

# Task 103 – Average price by supplier
SELECT
    `Supplier name`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Price`), 2) AS Average_Price,
    ROUND(MIN(`Price`), 2) AS Minimum_Price,
    ROUND(MAX(`Price`), 2) AS Maximum_Price
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Average_Price DESC;

# Task 104 – Average price by transportation mode
SELECT
    `Transportation modes`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Price`), 2) AS Average_Price,
    ROUND(MIN(`Price`), 2) AS Minimum_Price,
    ROUND(MAX(`Price`), 2) AS Maximum_Price
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY Average_Price DESC;
    
