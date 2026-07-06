Select TOP 10
ProductName,
sum(Sales) As TotalSales
From dbo.vw_CleanretialDB
Group by ProductName
ORDER by TotalSales DESC; 