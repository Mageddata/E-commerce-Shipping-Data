/* VERIFY DELAY PERCENTAGE*/
/* Warehouse_block*/
SELECT Warehouse_block,SUM(Reached_on_Time_Y_N)*100.00/COUNT(Reached_on_Time_Y_N) AS DELAY_PERCENT
FROM dbo.Train
GROUP BY Warehouse_block

SELECT Warehouse_block,SUM(Reached_on_Time_Y_N)*100.00/COUNT(Reached_on_Time_Y_N) AS DELAY_PERCENT
FROM dbo.Train
GROUP BY Warehouse_block

/*Mode_of_Shipment*/

SELECT Mode_of_Shipment,SUM(Reached_on_Time_Y_N)*100.00/COUNT(Reached_on_Time_Y_N) AS DELAY_PERCENT
FROM dbo.Train
GROUP BY Mode_of_Shipment

/*Weight_in_gms*/
SELECT Mode_of_Shipment,
SUM(Reached_on_Time_Y_N)*100.00/COUNT(Reached_on_Time_Y_N) AS DELAY_PERCENT,
      CASE WHEN Weight_in_gms < 2500 THEN 'Light' 
           WHEN Weight_in_gms BETWEEN  2500 AND  5000 THEN 'Medium'
           ELSE  'Heavy'
      END AS WEIGH
FROM dbo.Train

GROUP BY Mode_of_Shipment;


SELECT Mode_of_Shipment, SUM(Reached_on_Time_Y_N)*100.00/COUNT(Reached_on_Time_Y_N) AS DELAY_PERCENT,
      CASE WHEN Weight_in_gms < 2500 THEN 'Light' 
           WHEN Weight_in_gms BETWEEN  2500 AND  5000 THEN 'Medium'
           ELSE  'Heavy'
      END AS WEIGH

FROM dbo.Train

GROUP BY Mode_of_Shipment,
      CASE WHEN Weight_in_gms < 2500 THEN 'Light' 
           WHEN Weight_in_gms BETWEEN  2500 AND  5000 THEN 'Medium'
           ELSE  'Heavy'
      END ;



WITH CTE_DISCOUNT AS(
     SELECT 
            CASE WHEN Discount_offered <= 20 THEN '0-20'
                 WHEN Discount_offered BETWEEN 21 AND 40 THEN '21-40'
                 ELSE '41-65'
            END AS DISCOUNT_SEGMENTATION,Reached_on_Time_Y_N
     FROM dbo.Train
)
SELECT DISCOUNT_SEGMENTATION,COUNT(*)AS TOTAL_ORDERS,CAST(ROUND(SUM(Reached_on_Time_Y_N)*100.00/COUNT(Reached_on_Time_Y_N),2) AS DECIMAL(5,2)) AS DELAY_PERCENT
 
FROM CTE_DISCOUNT
GROUP BY DISCOUNT_SEGMENTATION


/* CREATING A VIEW WITH ALL FINDING*/
CREATE VIEW SUMMARY AS 
SELECT ID, Warehouse_block, Mode_of_Shipment, Weight_in_gms,
       Discount_offered,Reached_on_Time_Y_N, Customer_care_calls, Customer_rating, Prior_purchases,
       CASE WHEN Discount_offered <= 20 THEN '0-20'
            WHEN Discount_offered BETWEEN 21 AND 40 THEN '21-40'
            ELSE '41-65'
        END AS DISCOUNT_SEGMENTATION,
        CASE WHEN Weight_in_gms < 2500 THEN 'Light' 
           WHEN Weight_in_gms BETWEEN  2500 AND  5000 THEN 'Medium'
           ELSE  'Heavy'
        END AS WEIGHT , Product_importance
FROM dbo.Train

ALTER VIEW SUMMARY AS 
SELECT ID, Warehouse_block, Mode_of_Shipment, Weight_in_gms,
       Discount_offered,Reached_on_Time_Y_N, Customer_care_calls, Customer_rating, Prior_purchases,
       CASE WHEN Discount_offered <= 20 THEN '0-20'
            WHEN Discount_offered BETWEEN 21 AND 40 THEN '21-40'
            ELSE '41-65'
        END AS DISCOUNT_SEGMENTATION,
        CASE WHEN Weight_in_gms < 2500 THEN 'Light' 
           WHEN Weight_in_gms BETWEEN  2500 AND  5000 THEN 'Medium'
           ELSE  'Heavy'
        END AS WEIGHT , Product_importance
FROM dbo.Train



