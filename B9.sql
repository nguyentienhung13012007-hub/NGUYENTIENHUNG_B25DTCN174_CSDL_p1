-- B9 
-- C1
SELECT TOP 3 
    st.StoreName,
    SUM(s.TotalAmount) AS TotalRevenue
FROM Sales s
JOIN Stores st ON s.StoreID = st.StoreID
WHERE 
    DATEPART(quarter, s.SaleDate) = DATEPART(quarter, GETDATE())
    AND YEAR(s.SaleDate) = YEAR(GETDATE())
GROUP BY 
    st.StoreID, st.StoreName
ORDER BY 
    TotalRevenue DESC;

-- C2 
WITH Store5Sales AS (
    SELECT 
        sd.ProductID,
        SUM(sd.Quantity * sd.UnitPrice) AS ProductRevenue
    FROM SalesDetails sd
    JOIN Sales s ON sd.SaleID = s.SaleID
    WHERE 
        s.StoreID = 5
        AND YEAR(s.SaleDate) = YEAR(GETDATE()) - 1
    GROUP BY 
        sd.ProductID
)
SELECT 
    ss.ProductID,
    p.ProductName, -- Giả định từ bảng Products bên ngoài sơ đồ
    ss.ProductRevenue,
    (ss.ProductRevenue / SUM(ss.ProductRevenue) OVER()) * 100 AS ContributionPercentage
FROM Store5Sales ss
LEFT JOIN Products p ON ss.ProductID = p.ProductID; -- Bảng giả định


-- C3
SELECT 
    c.CustomerID,
    c.CustomerName,
    COUNT(s.SaleID) AS TotalOrders,
    SUM(s.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Sales s ON c.CustomerID = s.CustomerID
WHERE 
    YEAR(s.SaleDate) = 2024
GROUP BY 
    c.CustomerID, c.CustomerName
HAVING 
    SUM(s.TotalAmount) > 10000
ORDER BY 
    TotalSpent DESC;
