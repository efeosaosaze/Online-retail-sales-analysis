select*
from [Portfolio Project]..[Online Retail]

--Total revenue
select SUM(Quantity*Unitprice) AS 'Total Revenue'
from [Portfolio Project]..[Online Retail]

-- Top-Selling Products
Select description,SUM(Quantity) AS 'total sold'
from[Portfolio Project]..[Online Retail]
Group by Description
Order by [total sold] DESC

-- Best Customers
Select customerID,SUM(quantity*unitprice)AS 'Total Spent'
from[Portfolio Project]..[Online Retail]
Group by CustomerID
Order by [Total Spent]DESC

--Revenue by Country
select country, SUM(quantity*unitprice) AS Revenue
from[Portfolio Project]..[Online Retail]
Group by country
order by Revenue DESC

--Monthly Sales Trend
SELECT DATE_TRUNC('month', invoice_date) AS month,
SUM(quantity*unit_price) AS revenue
FROM[Portfolio Project]..[Online Retail]
GROUP BY month
ORDER BY month;
