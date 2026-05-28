CREATE DATABASE sales_db;
use sales_db;
select * from cleaned;

#Calculate Total Items in Cart by Product
select Product,sum(ItemsInCart)  from cleaned
GROUP BY Product;

#Count Cancelled Orders
select  count(CustomerID) from cleaned
where OrderStatus = 'Cancelled';

#Count Products with Unit Price Greater Than 500
select count(Product)
from cleaned
where UnitPrice > 500;

#Count Products with Unit Price Greater Than 500
select count(product)from cleaned;

#Count Products with Unit Price Greater Than 500
select PaymentMethod,
       COUNT(*) AS OrdersCount
from cleaned
GROUP BY PaymentMethod;

#Count Customers Without Coupon Usage
select count(CustomerID)
from cleaned
where CouponCode = 'No Coupon';

#Find Top 3 Products by Sales Revenue
select Product,SUM(TotalPrice) AS Sales
from cleaned
group by Product
order by Sales DESC
LIMIT 3;

#Find Customers with Orders Between 500 and 1500
select CustomerID  from cleaned
where TotalPrice BETWEEN 500 AND 1500;

#Calculate Revenue by Product
select Product,SUM(TotalPrice) AS Revenue
from cleaned
GROUP BY Product
ORDER BY Revenue DESC;