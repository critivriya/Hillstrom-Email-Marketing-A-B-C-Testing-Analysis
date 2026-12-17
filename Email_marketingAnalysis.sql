--- 1)How many customers participated in the experiment, and how were they distributed across the three campaign groups?
SELECT
    segment AS Campaign,
    COUNT(*) AS Total_Customers,
    SUM(CAST(conversion AS INT)) AS Total_Conversions,
    SUM(CAST(visit AS INT)) AS Total_Visits
FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis
GROUP BY segment
ORDER BY Total_Customers DESC;
-------------------------------------------------------------------------------------------------------------------------------
--- 2)Which email campaign performed best in terms of customer engagement and conversion?
SELECT
    segment AS Campaign,
    COUNT(*) AS Total_Customers,
    SUM(CAST(visit AS INT)) AS Total_Visits,
    SUM(CAST(conversion AS INT)) AS Total_Conversions,
    CAST(SUM(CAST(visit AS INT)) * 100.0 / COUNT(*)  AS DECIMAL(5, 2)) AS Visit_Rate,
    CAST(SUM(CAST(conversion AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5, 2)) AS Conversion_Rate
FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis
GROUP BY segment
ORDER BY Conversion_Rate DESC;
--------------------------------------------------------------------------------------------------------------------------------
--- 3) Which campaign generated the highest revenue, and how much did each assigned customer spend on average?
SELECT
    segment AS Campaign,
    COUNT(*) AS Total_Customers,
    CAST(SUM(spend) AS DECIMAL(12,2)) AS Total_Revenue,
    CAST(AVG(spend) AS DECIMAL(10,2)) AS Average_Spend
FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis
GROUP BY segment
ORDER BY Total_Revenue DESC;
--------------------------------------------------------------------------------------------------------------------------------
--- 4) Do new customers or existing customers respond better to email marketing campaigns?
SELECT
    segment AS Campaign,
    CASE
        WHEN newbie = 1 THEN 'New Customer'
        ELSE 'Existing Customer'
    END AS Customer_Type,

    COUNT(*) AS Total_Customers,
    SUM(CAST(visit AS INT)) AS Total_Visits,
    SUM(CAST(conversion AS INT)) AS Total_Conversions,
    CAST(SUM(CAST(conversion AS INT)) * 100.0 / COUNT(*)AS DECIMAL(5,2)) AS Conversion_Rate
FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis
GROUP BY
    segment,
    newbie
ORDER BY
    Customer_Type,
    Conversion_Rate DESC;
----------------------------------------------------------------------------------------------------------------------------------
--- 5) Does a customer's previous spending behaviour influence their response to email marketing campaigns?
SELECT
    history_segment AS Purchase_History,
    segment AS Campaign,
    COUNT(*) AS Total_Customers,
    SUM(CAST(conversion AS INT)) AS Total_Conversions,
    CAST(SUM(CAST(conversion AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS Conversion_Rate
FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis
GROUP BY
    history_segment,
    segment
ORDER BY
    MIN(history) ASC,
    Conversion_Rate DESC;
-------------------------------------------------------------------------------------------------------------------------------
--- 6) Does the time since a customer's last purchase influence their response to email marketing campaigns?
WITH Recency_Analysis AS
(
    SELECT
        CASE
            WHEN recency <= 3 THEN '0-3 Months'
            WHEN recency <= 6 THEN '4-6 Months'
            WHEN recency <= 9 THEN '7-9 Months'
            ELSE '10-12 Months'
        END AS Recency_Group,

        segment AS Campaign,
        COUNT(*) AS Total_Customers,
        SUM(CAST(visit AS INT)) AS Total_Visits,
        SUM(CAST(conversion AS INT)) AS Total_Conversions,
        CAST(SUM(CAST(conversion AS INT)) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS Conversion_Rate
    FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis
    GROUP BY
        CASE
            WHEN recency <= 3 THEN '0-3 Months'
            WHEN recency <= 6 THEN '4-6 Months'
            WHEN recency <= 9 THEN '7-9 Months'
            ELSE '10-12 Months'
        END,
        segment
)

SELECT *
FROM Recency_Analysis

ORDER BY
    CASE Recency_Group
        WHEN '0-3 Months' THEN 1
        WHEN '4-6 Months' THEN 2
        WHEN '7-9 Months' THEN 3
        ELSE 4
    END,
    Conversion_Rate DESC;
--------------------------------------------------------------------------------------------------------------------------------
--- 7)How do the three email campaigns rank based on their conversion rates?
WITH Campaign_Performance AS
(
    SELECT
        segment AS Campaign,
        COUNT(*) AS Total_Customers,
        SUM(CAST(conversion AS INT)) AS Total_Conversions,
        CAST(
            SUM(CAST(conversion AS INT)) * 100.0 / COUNT(*)
            AS DECIMAL(5,2)
        ) AS Conversion_Rate
    FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis
    GROUP BY segment
)
SELECT
    Campaign,
    Total_Customers,
    Total_Conversions,
    Conversion_Rate,
    RANK() OVER (ORDER BY Conversion_Rate DESC) AS Campaign_Rank
FROM Campaign_Performance
ORDER BY Campaign_Rank;
-------------------------------------------------------------------------------------------------------------------------
--- 8)How much did each email campaign improve conversion compared with customers who received no email?
WITH Campaign_Performance AS
(
    SELECT
        segment AS Campaign,
        COUNT(*) AS Total_Customers,
        SUM(CAST(conversion AS INT)) AS Total_Conversions,
        CAST(
            SUM(CAST(conversion AS INT)) * 100.0 / COUNT(*)
            AS DECIMAL(8,4)
        ) AS Conversion_Rate
    FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis
    GROUP BY segment
),
Control_Group AS
(
    SELECT Conversion_Rate AS Control_Conversion_Rate
    FROM Campaign_Performance
    WHERE Campaign = 'No E-Mail'
)
SELECT
    cp.Campaign,
    cp.Total_Customers,
    cp.Total_Conversions,
    cp.Conversion_Rate,
    cg.Control_Conversion_Rate,
    CAST(
        cp.Conversion_Rate - cg.Control_Conversion_Rate
        AS DECIMAL(8,4)
    ) AS Absolute_Lift_PP,
    CAST(
        (cp.Conversion_Rate - cg.Control_Conversion_Rate)
        * 100.0 / NULLIF(cg.Control_Conversion_Rate, 0)
        AS DECIMAL(8,2)
    ) AS Relative_Lift_Percentage
FROM Campaign_Performance cp
CROSS JOIN Control_Group cg
WHERE cp.Campaign <> 'No E-Mail'
ORDER BY Relative_Lift_Percentage DESC;
----------------------------------------------------------------------------------------------------------------------
--- 9)Does the effectiveness of email campaigns differ depending on how customers previously purchased products?
SELECT
    channel AS Purchase_Channel,
    segment AS Campaign,
    COUNT(*) AS Total_Customers,
    SUM(CAST(visit AS INT)) AS Total_Visits,
    SUM(CAST(conversion AS INT)) AS Total_Conversions,
    CAST(
        SUM(CAST(conversion AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Conversion_Rate,
    CAST(
        SUM(spend) AS DECIMAL(12,2)
    ) AS Total_Revenue,
    CAST(
        AVG(spend) AS DECIMAL(10,2)
    ) AS Average_Spend
FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis
GROUP BY
    channel,
    segment
ORDER BY
    channel,
    Conversion_Rate DESC;
------------------------------------------------------------------------------------------------------------------
--- 10) Do customers with previous men's or women's product purchases respond differently to email campaigns?
SELECT
    segment AS Campaign,

    CASE
        WHEN mens = 1 AND womens = 1 THEN 'Both Categories'
        WHEN mens = 1 AND womens = 0 THEN 'Mens Products Only'
        WHEN mens = 0 AND womens = 1 THEN 'Womens Products Only'
        ELSE 'Neither Category'
    END AS Purchase_Category,

    COUNT(*) AS Total_Customers,

    SUM(CAST(conversion AS INT)) AS Total_Conversions,

    CAST(
        SUM(CAST(conversion AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Conversion_Rate,

    CAST(SUM(spend) AS DECIMAL(12,2)) AS Total_Revenue,

    CAST(AVG(spend) AS DECIMAL(10,2)) AS Average_Spend

FROM dbo.Hillstrom_Email_Marketing_Experiment_Analysis

GROUP BY
    segment,
    CASE
        WHEN mens = 1 AND womens = 1 THEN 'Both Categories'
        WHEN mens = 1 AND womens = 0 THEN 'Mens Products Only'
        WHEN mens = 0 AND womens = 1 THEN 'Womens Products Only'
        ELSE 'Neither Category'
    END

ORDER BY
    Purchase_Category,
    Conversion_Rate DESC;
------------------------------------------------------------------------------------------------------------------------------