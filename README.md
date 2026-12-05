<img width="609" height="339" alt="Screenshot 2026-12-05 020405" src="https://github.com/user-attachments/assets/ccbd8fc3-a48c-4744-a14f-31f40e4b3edf" />


# E-Commerce Shipping Delay & Delivery Performance Analysis

## Project Overview
An end-to-end Supply Chain & Logistics analytics project examining **10,999 e-commerce shipments** to uncover the root causes behind a **59.67% overall delay rate** and identify actionable operational improvements.

## Tools Used
- **SQL Server / Excel:** Data cleaning, segmentation, and KPI calculation.
- **Power BI:** Interactive executive dashboard design.
- **PowerPoint:** Business storytelling and executive presentation.

## Key Insights
- **Overall Performance:** Only **40.33%** of shipments arrived on time, while **59.67% (6,563 shipments)** experienced delays.
- **Discount Impact:** Orders with discounts **above 20%** experienced a dramatic spike in delay rates (reaching **100%** in higher discount tiers), signaling a disconnect between promotional campaigns and fulfillment capacity.
- **Product Importance & Weight:** High-importance products showed a **64.98%** delay rate, while lightweight shipments faced higher delay pressure compared to heavier loads.
- **Warehouse Consistency:** Delay rates across Warehouses A–F were tightly clustered (**58.65% – 60.23%**), indicating a systemic process issue rather than a single underperforming facility.

## Operational Recommendations
1. **Cross-Functional Alignment:** Sync marketing campaigns and discount promotions (>20%) with Supply Chain capacity planning in advance.
2. **Priority Handling:** Implement early tracking and dedicated dispatch workflows for high-importance products.
3. **Scheduling Optimization:** Review batching and dispatch rules for lightweight shipments.
4. **Process Standardization:** Establish unified fulfillment SLAs across all warehouse blocks.

```sql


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

```sql
/* VERIFY DELAY PERCENTAGE*/
/* Warehouse_block*/
SELECT Warehouse_block,SUM(Reached_on_Time_Y_N)*100.00/COUNT(Reached_on_Time_Y_N) AS DELAY_PERCENT
FROM dbo.Train
GROUP BY Warehouse_block

SELECT Warehouse_block,SUM(Reached_on_Time_Y_N)*100.00/COUNT(Reached_on_Time_Y_N) AS DELAY_PERCENT
FROM dbo.Train
GROUP BY Warehouse_block
```

/*Mode_of_Shipment*/
```sql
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
```
