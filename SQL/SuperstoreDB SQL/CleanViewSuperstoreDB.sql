CREATE VIEW vw_CleanretialDB AS 
Select 
[Row ID] as RowID,
[Order ID] as OrderID,

TRY_CONVERT(date, [Order Date]) AS OrderDate,
TRY_CONVERT(date, [Ship Date]) As ShipDate,

[Ship Mode] AS ShipMonth,
LTRIM(RTRIM([Ship Mode])) AS ShipMode,

[Customer ID] AS CustomerID,
LTRIM(RTRIM([Customer Name])) AS CustomerName,
LTRIM(RTRIM([Gender])) AS Gender,
LTRIM(RTRIM([Segment])) AS Segment,
[Contact ID] AS CountactID,
LTRIM(RTRIM([Addressline])) AS AddressLine,
LTRIM(RTRIM([Contact])) AS Contact,
LTRIM(RTRIM([Email])) AS Email,
[Postal Code] AS PostalCode,
LTRIM(RTRIM([City])) AS City,
LTRIM(RTRIM([State])) AS State,
LTRIM(RTRIM([Country])) AS Country,
LTRIM(RTRIM([Region])) AS Region,
LTRIM(RTRIM([Market])) AS Market,

[Product ID] AS ProductID,
[Category ID] AS CategoryID,
LTRIM(RTRIM([Category])) AS Category,
[Sub Category ID] As SubCategoryID,
LTRIM(RTRIM([Sub-Category])) As SubCategory,
LTRIM(RTRIM([Product Name])) AS ProductName,

TRY_CONVERT(decimal(18,2), [Unit Price]) AS UnitPrice,
TRY_CONVERT(decimal(18,2), [Sales]) AS Sales,
TRY_CONVERT(int, [Quantity]) AS Quantity,
TRY_CONVERT(decimal(18,4), [Discount]) AS Discount,
TRY_CONVERT(decimal(18,2), [Profit]) AS Profit,
TRY_CONVERT(decimal(18,2), [Shipping Cost]) AS ShippingCost,
LTRIM(RTRIM([Order Priority])) AS OrderPriority,
TRY_CONVERT(int, [Year]) AS OrderYear,


DATEDIFF(
DAY,
	TRY_CONVERT(date, [Order Date]),
	TRY_CONVERT(date, [Ship Date])
	)
AS DeliveryLeadTimeDays,

TRY_CONVERT(decimal(18,2),[Sales]) * 
(1 - ISNULL(TRY_CONVERT(decimal(18,4), [Discount]), 0)) AS NetSales,

CASE 
	WHEN TRY_CONVERT(decimal(18,2), [Sales]) = 0 then Null
	ELSE TRY_CONVERT(decimal(18,2), [Profit]) * 100.0
	/ nullif(TRY_CONVERT (decimal(18,2),[Sales]),0)
END as ProfitMarginPct

From retailDB

GO