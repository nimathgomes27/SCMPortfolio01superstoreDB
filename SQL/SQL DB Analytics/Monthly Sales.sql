Select Year(OrderDate)AS Year,
Month(OrderDate) AS Month,
Sum(Sales) as Sales
from vw_CleanretialDB
Group by Year(OrderDate),
Month(OrderDate)
Order by 
Year,
Month;