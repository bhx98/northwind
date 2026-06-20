USE northwind

go

--Average Purchase Frequency (APF)
SELECT Year(orderdate)                                                     AS
       OrderYear
       ,
       Count(*)
       AS TotalOrder,
       Count(DISTINCT customerid)                                          AS
       Customer,
       Cast(Count(*) * 1.0 / Count(DISTINCT customerid) AS DECIMAL(18, 2)) AS
       APF
FROM   orders
GROUP  BY Year(orderdate)
ORDER  BY orderyear 