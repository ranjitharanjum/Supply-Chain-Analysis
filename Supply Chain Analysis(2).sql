# Task 114 – Production volume by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    SUM(`Production volumes`) AS Total_Production,
    ROUND(AVG(`Production volumes`), 2) AS Average_Production,
    MIN(`Production volumes`) AS Minimum_Production,
    MAX(`Production volumes`) AS Maximum_Production
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Product type`,
    Total_Production DESC;   
    
# Task 115 – Manufacturing costs by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Manufacturing costs`), 2) AS Average_Manufacturing_Cost,
    ROUND(MIN(`Manufacturing costs`), 2) AS Minimum_Cost,
    ROUND(MAX(`Manufacturing costs`), 2) AS Maximum_Cost
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Product type`,
    Average_Manufacturing_Cost DESC;
    
# Task 116 – Manufacturing lead time by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Manufacturing lead time`), 2) AS Average_Manufacturing_Lead_Time,
    MIN(`Manufacturing lead time`) AS Minimum_Lead_Time,
    MAX(`Manufacturing lead time`) AS Maximum_Lead_Time
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Product type`,
    Average_Manufacturing_Lead_Time DESC;
    
# Task 117 – Defect rates by supplier and product type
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
    `Product type`,
    Average_Defect_Rate DESC;
    
# Task 118 – Inspection results by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN `Inspection results` = 'Pass' THEN 1 ELSE 0 END) AS Passed,
    SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END) AS Failed,
    SUM(CASE WHEN `Inspection results` = 'Pending' THEN 1 ELSE 0 END) AS Pending
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Product type`,
    Failed DESC;
    
# Task 119 – Inspection failure percentage by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    SUM(CASE WHEN `Inspection results` = 'Pass' THEN 1 ELSE 0 END) AS Passed,
    SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END) AS Failed,
    SUM(CASE
        WHEN `Inspection results` IN ('Pass', 'Fail') THEN 1
        ELSE 0
    END) AS Completed_Inspections,
    ROUND(
        100.0 * SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE
            WHEN `Inspection results` IN ('Pass', 'Fail') THEN 1
            ELSE 0
        END), 0),
        2
    ) AS Failure_Percentage
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Product type`,
    Failure_Percentage DESC;
    
# Task 120 – Average order quantity by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    SUM(`Order quantities`) AS Total_Order_Quantity,
    ROUND(AVG(`Order quantities`), 2) AS Average_Order_Quantity,
    MIN(`Order quantities`) AS Minimum_Order_Quantity,
    MAX(`Order quantities`) AS Maximum_Order_Quantity
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Product type`,
    Total_Order_Quantity DESC;
    
# Task 121 – Shipping time by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    MIN(`Shipping times`) AS Minimum_Shipping_Time,
    MAX(`Shipping times`) AS Maximum_Shipping_Time
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Product type`,
    Average_Shipping_Time;
    
# Task 122 – Shipping costs by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(MIN(`Shipping costs`), 2) AS Minimum_Shipping_Cost,
    ROUND(MAX(`Shipping costs`), 2) AS Maximum_Shipping_Cost
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`
ORDER BY
    `Product type`,
    Average_Shipping_Cost;
    
# Task 123 – Transportation mode by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    `Transportation modes`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`,
    `Transportation modes`
ORDER BY
    `Product type`,
    `Supplier name`,
    Total_Records DESC;
    
# Task 124 – Route performance by supplier and product type
SELECT
    `Supplier name`,
    `Product type`,
    `Routes`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(AVG(`Costs`), 2) AS Average_Cost_Value
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Product type`,
    `Routes`
ORDER BY
    `Product type`,
    `Supplier name`,
    Total_Records DESC;
    
# Task 125 – Overall route performance
SELECT
    `Routes`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(AVG(`Costs`), 2) AS Average_Cost_Value,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue
FROM supply_chain_data
GROUP BY `Routes`
ORDER BY Average_Shipping_Time;

# Task 126 – Route performance by product type
SELECT
    `Product type`,
    `Routes`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Routes`
ORDER BY
    `Product type`,
    Average_Shipping_Time;
    
# Task 127 – Customer demographics by product type
SELECT
    d.`Product type`,
    d.`Customer demographics`,
    d.Total_Records,
    ROUND(
        d.Total_Records * 100.0 / t.Product_Total,
        2
    ) AS Percentage
FROM
(
    SELECT
        `Product type`,
        `Customer demographics`,
        COUNT(*) AS Total_Records
    FROM supply_chain_data
    GROUP BY
        `Product type`,
        `Customer demographics`
) d
JOIN
(
    SELECT
        `Product type`,
        COUNT(*) AS Product_Total
    FROM supply_chain_data
    GROUP BY `Product type`
) t
ON d.`Product type` = t.`Product type`
ORDER BY
    d.`Product type`,
    d.Total_Records DESC;
    
# Task 128 – Revenue by customer demographics and product type
SELECT
    `Product type`,
    `Customer demographics`,
    COUNT(*) AS Total_Records,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Customer demographics`
ORDER BY
    `Product type`,
    Total_Revenue DESC;
    
# Task 129 – Products sold by customer demographics and product type
SELECT
    `Product type`,
    `Customer demographics`,
    COUNT(*) AS Total_Records,
    SUM(`Number of products sold`) AS Total_Products_Sold,
    ROUND(AVG(`Number of products sold`), 2) AS Average_Products_Sold
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Customer demographics`
ORDER BY
    `Product type`,
    Total_Products_Sold DESC;
    
# Task 130 – Average order quantity by customer demographics and product type
SELECT
    `Product type`,
    `Customer demographics`,
    COUNT(*) AS Total_Records,
    SUM(`Order quantities`) AS Total_Order_Quantity,
    ROUND(AVG(`Order quantities`), 2) AS Average_Order_Quantity
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Customer demographics`
ORDER BY
    `Product type`,
    Average_Order_Quantity DESC;
    
# Task 131 – Stock levels by customer demographics and product type
SELECT
    `Product type`,
    `Customer demographics`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Stock levels`), 2) AS Average_Stock,
    MIN(`Stock levels`) AS Minimum_Stock,
    MAX(`Stock levels`) AS Maximum_Stock
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Customer demographics`
ORDER BY
    `Product type`,
    Average_Stock DESC;
    
# Task 132 – Availability by customer demographics and product type
SELECT
    `Product type`,
    `Customer demographics`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Availability`), 2) AS Average_Availability,
    MIN(`Availability`) AS Minimum_Availability,
    MAX(`Availability`) AS Maximum_Availability
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Customer demographics`
ORDER BY
    `Product type`,
    Average_Availability DESC;
    
# Task 133 – Production volume by customer demographics and product type
SELECT
    `Product type`,
    `Customer demographics`,
    COUNT(*) AS Total_Records,
    SUM(`Production volumes`) AS Total_Production,
    ROUND(AVG(`Production volumes`), 2) AS Average_Production
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Customer demographics`
ORDER BY
    `Product type`,
    Total_Production DESC;
    
# Task 134 – Manufacturing costs by customer demographics and product type
SELECT
    `Product type`,
    `Customer demographics`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Manufacturing costs`), 2) AS Average_Manufacturing_Cost,
    ROUND(MIN(`Manufacturing costs`), 2) AS Minimum_Cost,
    ROUND(MAX(`Manufacturing costs`), 2) AS Maximum_Cost
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Customer demographics`
ORDER BY
    `Product type`,
    Average_Manufacturing_Cost DESC;
    
# Task 135 – Manufacturing lead time by customer demographics and product type
SELECT
    `Product type`,
    `Customer demographics`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Manufacturing lead time`), 2) AS Average_Manufacturing_Lead_Time,
    MIN(`Manufacturing lead time`) AS Minimum_Lead_Time,
    MAX(`Manufacturing lead time`) AS Maximum_Lead_Time
FROM supply_chain_data
GROUP BY
    `Product type`,
    `Customer demographics`
ORDER BY
    `Product type`,
    Average_Manufacturing_Lead_Time DESC;
    
# Task 136 – Revenue by Supplier and Transportation Mode
SELECT
    `Supplier name`,
    `Transportation modes`,
    COUNT(*) AS Total_Records,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Transportation modes`
ORDER BY
    `Supplier name`,
    Total_Revenue DESC;
    
# Task 137 – Shipping Cost by Supplier and Transportation Mode
SELECT
    `Supplier name`,
    `Transportation modes`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(MIN(`Shipping costs`), 2) AS Minimum_Shipping_Cost,
    ROUND(MAX(`Shipping costs`), 2) AS Maximum_Shipping_Cost
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Transportation modes`
ORDER BY
    `Supplier name`,
    Average_Shipping_Cost;
    
# Task 138 – Shipping Time by Supplier and Transportation Mode
SELECT
    `Supplier name`,
    `Transportation modes`,
    COUNT(*) AS Total_Records,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    MIN(`Shipping times`) AS Minimum_Shipping_Time,
    MAX(`Shipping times`) AS Maximum_Shipping_Time
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Transportation modes`
ORDER BY
    `Supplier name`,
    Average_Shipping_Time;
    
# Task 139 – Route Performance by Supplier
SELECT
    `Supplier name`,
    `Routes`,
    COUNT(*) AS Total_Records,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY
    `Supplier name`,
    `Routes`
ORDER BY
    `Supplier name`,
    Total_Revenue DESC;
    
# Task 140 – Overall Supplier and Route Performance
SELECT
    `Supplier name`,
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT `Routes`) AS Number_of_Routes,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Total_Revenue DESC;

# Task 141 – Overall Supplier Performance Scorecard
SELECT
    `Supplier name`,
    COUNT(*) AS Total_Records,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Time,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    SUM(CASE
        WHEN `Inspection results` = 'Fail' THEN 1
        ELSE 0
    END) AS Failed_Inspections,
    SUM(CASE
        WHEN `Inspection results` = 'Pending' THEN 1
        ELSE 0
    END) AS Pending_Inspections
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Total_Revenue DESC;

# Task 142 – Supplier Inspection Completion and Failure Rates
SELECT
    `Supplier name`,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN `Inspection results` = 'Pass' THEN 1
        ELSE 0
    END) AS Passed_Inspections,
    SUM(CASE
        WHEN `Inspection results` = 'Fail' THEN 1
        ELSE 0
    END) AS Failed_Inspections,
    SUM(CASE
        WHEN `Inspection results` = 'Pending' THEN 1
        ELSE 0
    END) AS Pending_Inspections,
    ROUND(
        100.0 * SUM(CASE
            WHEN `Inspection results` = 'Fail' THEN 1
            ELSE 0
        END)
        / NULLIF(SUM(CASE
            WHEN `Inspection results` IN ('Pass', 'Fail') THEN 1
            ELSE 0
        END), 0),
        2
    ) AS Completed_Inspection_Failure_Percentage
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Completed_Inspection_Failure_Percentage DESC;

# Task 143 – Overall Supply Chain KPI Summary
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT SKU) AS Unique_SKUs,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue,
    SUM(`Number of products sold`) AS Total_Products_Sold,
    SUM(`Order quantities`) AS Total_Order_Quantity,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Time,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(
        100.0 * SUM(CASE WHEN `Inspection results` = 'Fail' THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN `Inspection results` IN ('Pass', 'Fail') THEN 1 ELSE 0 END), 0),
        2
    ) AS Completed_Inspection_Failure_Percentage
FROM supply_chain_data;

# Task 144 – Overall Product Type Performance
SELECT
    `Product type`,
    COUNT(*) AS Total_Records,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    SUM(`Number of products sold`) AS Total_Products_Sold,
    SUM(`Order quantities`) AS Total_Order_Quantity,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Revenue DESC;

# Task 145 – Product Type Revenue Contribution
SELECT
    `Product type`,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(
        100.0 * SUM(`Revenue generated`)
        / (SELECT SUM(`Revenue generated`)
           FROM supply_chain_data),
        2
    ) AS Revenue_Contribution_Percentage
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Revenue DESC;

# Task 146 – Product Type Performance Dashboard Dataset
SELECT
    `Product type`,
    COUNT(*) AS Total_SKUs,
    ROUND(SUM(`Revenue generated`), 2) AS Total_Revenue,
    ROUND(AVG(`Revenue generated`), 2) AS Average_Revenue,
    SUM(`Number of products sold`) AS Total_Products_Sold,
    SUM(`Order quantities`) AS Total_Order_Quantity,
    ROUND(AVG(`Price`), 2) AS Average_Price,
    ROUND(AVG(`Stock levels`), 2) AS Average_Stock_Level,
    ROUND(AVG(`Availability`), 2) AS Average_Availability,
    ROUND(AVG(`Defect rates`), 2) AS Average_Defect_Rate,
    ROUND(AVG(`Lead times`), 2) AS Average_Lead_Time,
    ROUND(AVG(`Shipping times`), 2) AS Average_Shipping_Time,
    ROUND(AVG(`Shipping costs`), 2) AS Average_Shipping_Cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Total_Revenue DESC;