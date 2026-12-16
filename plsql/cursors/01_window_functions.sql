
-- Student: Ishimwe Uwase Diane
-- Student ID: 20252SEN154
-- Group: I
-- Project: CraftConnect Rwanda
-- Phase V: Window Function Analytics

-- 1. Rank products by total sales quantity
SELECT
    P.PRODUCT_ID,
    P.PRODUCT_NAME,
    NVL(SUM(OI.QUANTITY), 0) AS TOTAL_SOLD,
    RANK() OVER (
        ORDER BY NVL(SUM(OI.QUANTITY), 0) DESC
    ) AS SALES_RANK
FROM PRODUCT P
LEFT JOIN ORDER_ITEMS OI
    ON P.PRODUCT_ID = OI.PRODUCT_ID
GROUP BY P.PRODUCT_ID, P.PRODUCT_NAME
ORDER BY SALES_RANK;

-- 2. Calculate each order total and compare with previous order
SELECT
    ORDER_ID,
    ORDER_DATE,
    TOTAL_AMOUNT,
    LAG(TOTAL_AMOUNT, 1, 0) OVER (
        ORDER BY ORDER_DATE, ORDER_ID
    ) AS PREVIOUS_ORDER_TOTAL
FROM ORDERS;

-- 3. Calculate running sales total
SELECT
    ORDER_ID,
    ORDER_DATE,
    TOTAL_AMOUNT,
    SUM(TOTAL_AMOUNT) OVER (
        ORDER BY ORDER_DATE, ORDER_ID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS RUNNING_TOTAL
FROM ORDERS;

-- 4. Rank customers by number of orders
SELECT
    CUSTOMER_ID,
    COUNT(*) AS TOTAL_ORDERS,
    DENSE_RANK() OVER (
        ORDER BY COUNT(*) DESC
    ) AS CUSTOMER_RANK
FROM ORDERS
GROUP BY CUSTOMER_ID;
