/* ==========================================
   PROJECT: SALES DATA ANALYSIS
   DATASET: SAMPLE SUPERSTORE
   DATABASE: ORACLE
   TOTAL RECORDS: 9,994
   ========================================== */


/* 1. OVERALL DATASET INFORMATION */

SELECT COUNT(*) AS TOTAL_RECORDS
FROM SALES_DATA;


/* 2. OVERALL BUSINESS PERFORMANCE */

SELECT
    SUM(SALES) AS TOTAL_SALES,
    SUM(PROFIT) AS TOTAL_PROFIT,
    SUM(QUANTITY) AS TOTAL_QUANTITY,
    COUNT(DISTINCT ORDER_ID) AS TOTAL_ORDERS,
    COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_CUSTOMERS
FROM SALES_DATA;
/* ==========================================
   3. CATEGORY-WISE SALES ANALYSIS
   ========================================== */

SELECT
    CATEGORY,
    SUM(SALES) AS TOTAL_SALES
FROM SALES_DATA
GROUP BY CATEGORY
ORDER BY TOTAL_SALES DESC;


/* ==========================================
   4. CATEGORY-WISE PROFIT ANALYSIS
   ========================================== */

SELECT
    CATEGORY,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM SALES_DATA
GROUP BY CATEGORY
ORDER BY TOTAL_PROFIT DESC;


/* ==========================================
   5. SUB-CATEGORY-WISE SALES ANALYSIS
   ========================================== */

SELECT
    SUB_CATEGORY,
    SUM(SALES) AS TOTAL_SALES
FROM SALES_DATA
GROUP BY SUB_CATEGORY
ORDER BY TOTAL_SALES DESC;


/* ==========================================
   6. SUB-CATEGORY-WISE PROFIT ANALYSIS
   ========================================== */

SELECT
    SUB_CATEGORY,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM SALES_DATA
GROUP BY SUB_CATEGORY
ORDER BY TOTAL_PROFIT DESC;

/* ==========================================
   7. REGION-WISE SALES ANALYSIS
   ========================================== */

SELECT
    REGION,
    SUM(SALES) AS TOTAL_SALES
FROM SALES_DATA
GROUP BY REGION
ORDER BY TOTAL_SALES DESC;


/* ==========================================
   8. REGION-WISE PROFIT ANALYSIS
   ========================================== */

SELECT
    REGION,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM SALES_DATA
GROUP BY REGION
ORDER BY TOTAL_PROFIT DESC;


/* ==========================================
   9. TOP 10 STATES BY SALES
   ========================================== */

SELECT *
FROM (
    SELECT
        STATE,
        SUM(SALES) AS TOTAL_SALES
    FROM SALES_DATA
    GROUP BY STATE
    ORDER BY TOTAL_SALES DESC
)
WHERE ROWNUM <= 10;

/* ==========================================
   10. TOP 10 CUSTOMERS BY SALES
   ========================================== */

SELECT *
FROM (
    SELECT
        CUSTOMER_NAME,
        SUM(SALES) AS TOTAL_SALES
    FROM SALES_DATA
    GROUP BY CUSTOMER_NAME
    ORDER BY TOTAL_SALES DESC
)
WHERE ROWNUM <= 10;


/* ==========================================
   11. TOP 10 CUSTOMERS BY PROFIT
   ========================================== */

SELECT *
FROM (
    SELECT
        CUSTOMER_NAME,
        SUM(PROFIT) AS TOTAL_PROFIT
    FROM SALES_DATA
    GROUP BY CUSTOMER_NAME
    ORDER BY TOTAL_PROFIT DESC
)
WHERE ROWNUM <= 10;


/* ==========================================
   12. TOP 10 PRODUCTS BY SALES
   ========================================== */

SELECT *
FROM (
    SELECT
        PRODUCT_NAME,
        SUM(SALES) AS TOTAL_SALES
    FROM SALES_DATA
    GROUP BY PRODUCT_NAME
    ORDER BY TOTAL_SALES DESC
)
WHERE ROWNUM <= 10;


/* ==========================================
   13. TOTAL UNIQUE CUSTOMERS
   ========================================== */

SELECT
    COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_CUSTOMERS
FROM SALES_DATA;


/* ==========================================
   14. CUSTOMER ORDER FREQUENCY
   ========================================== */

SELECT
    CUSTOMER_NAME,
    COUNT(DISTINCT ORDER_ID) AS TOTAL_ORDERS,
    SUM(SALES) AS TOTAL_SALES
FROM SALES_DATA
GROUP BY CUSTOMER_NAME
ORDER BY TOTAL_ORDERS DESC;

/* ==========================================
   15. SHIPPING MODE-WISE ORDER COUNT
   ========================================== */

SELECT
    SHIP_MODE,
    COUNT(*) AS TOTAL_RECORDS
FROM SALES_DATA
GROUP BY SHIP_MODE
ORDER BY TOTAL_RECORDS DESC;


/* ==========================================
   16. SHIPPING MODE-WISE SALES AND PROFIT
   ========================================== */

SELECT
    SHIP_MODE,
    SUM(SALES) AS TOTAL_SALES,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM SALES_DATA
GROUP BY SHIP_MODE
ORDER BY TOTAL_SALES DESC;


/* ==========================================
   17. YEAR-WISE SALES ANALYSIS
   ========================================== */

SELECT
    EXTRACT(YEAR FROM ORDER_DATE) AS ORDER_YEAR,
    SUM(SALES) AS TOTAL_SALES
FROM SALES_DATA
GROUP BY EXTRACT(YEAR FROM ORDER_DATE)
ORDER BY ORDER_YEAR;


/* ==========================================
   18. YEAR-WISE PROFIT ANALYSIS
   ========================================== */

SELECT
    EXTRACT(YEAR FROM ORDER_DATE) AS ORDER_YEAR,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM SALES_DATA
GROUP BY EXTRACT(YEAR FROM ORDER_DATE)
ORDER BY ORDER_YEAR;
/* ==========================================
   19. AVERAGE SALES, PROFIT AND DISCOUNT
   ========================================== */

SELECT
    AVG(SALES) AS AVG_SALES,
    AVG(PROFIT) AS AVG_PROFIT,
    AVG(DISCOUNT) AS AVG_DISCOUNT
FROM SALES_DATA;


/* ==========================================
   20. HIGHEST AND LOWEST SALES AND PROFIT
   ========================================== */

SELECT
    MAX(SALES) AS HIGHEST_SALES,
    MIN(SALES) AS LOWEST_SALES,
    MAX(PROFIT) AS HIGHEST_PROFIT,
    MIN(PROFIT) AS LOWEST_PROFIT
FROM SALES_DATA;


/* ==========================================
   21. DISCOUNT-WISE AVERAGE PROFIT
   ========================================== */

SELECT
    DISCOUNT,
    AVG(PROFIT) AS AVG_PROFIT,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM SALES_DATA
GROUP BY DISCOUNT
ORDER BY DISCOUNT;


/* ==========================================
   22. LOSS-MAKING SUB-CATEGORIES
   ========================================== */

SELECT
    SUB_CATEGORY,
    SUM(SALES) AS TOTAL_SALES,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM SALES_DATA
GROUP BY SUB_CATEGORY
HAVING SUM(PROFIT) < 0
ORDER BY TOTAL_PROFIT;
/* ==========================================
   23. SEGMENT-WISE SALES ANALYSIS
   ========================================== */

SELECT
    SEGMENT,
    SUM(SALES) AS TOTAL_SALES
FROM SALES_DATA
GROUP BY SEGMENT
ORDER BY TOTAL_SALES DESC;


/* ==========================================
   24. SEGMENT-WISE PROFIT ANALYSIS
   ========================================== */

SELECT
    SEGMENT,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM SALES_DATA
GROUP BY SEGMENT
ORDER BY TOTAL_PROFIT DESC;


/* ==========================================
   25. MONTHLY SALES ANALYSIS
   ========================================== */

SELECT
    EXTRACT(MONTH FROM ORDER_DATE) AS ORDER_MONTH,
    SUM(SALES) AS TOTAL_SALES
FROM SALES_DATA
GROUP BY EXTRACT(MONTH FROM ORDER_DATE)
ORDER BY ORDER_MONTH;


/* ==========================================
   26. MONTHLY PROFIT ANALYSIS
   ========================================== */

SELECT
    EXTRACT(MONTH FROM ORDER_DATE) AS ORDER_MONTH,
    SUM(PROFIT) AS TOTAL_PROFIT
FROM SALES_DATA
GROUP BY EXTRACT(MONTH FROM ORDER_DATE)
ORDER BY ORDER_MONTH;

/* ==========================================
   27. AVERAGE ORDER VALUE (AOV)
   ========================================== */

SELECT
    SUM(SALES) / COUNT(DISTINCT ORDER_ID) AS AVERAGE_ORDER_VALUE
FROM SALES_DATA;


/* ==========================================
   28. PROFIT MARGIN ANALYSIS
   ========================================== */

SELECT
    ROUND(
        (SUM(PROFIT) / SUM(SALES)) * 100,
        2
    ) AS PROFIT_MARGIN_PERCENT
FROM SALES_DATA;