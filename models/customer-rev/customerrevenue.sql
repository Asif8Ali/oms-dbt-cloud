SELECT
    OS.CustomerID,
    C.CustomerName,
    SUM(OS.OrderCount) AS OrderCount,
    SUM(OS.Revenue) AS Revenue
FROM
    SLEEKMART_OMS_DEV('orders_fact') OS
JOIN
   SLEEKMART_OMS_DEV('customers_stg') C ON OS.CustomerID = C.CustomerID
GROUP BY
    OS.CustomerID,
    C.CustomerName