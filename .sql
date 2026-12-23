/*Part 1 — Date Functions
Question 1
 Easy

Task:
Write a SQL query to retrieve:
- OrderID
- OrderDate
- Year of OrderDate
- Month number of OrderDate
- Month name of OrderDate
From Sales.Orders.
Sort the result by OrderDate in descending order.*/

SELECT 
OrderId,
OrderDate,
year(OrderDate) as Order_Year,
Month(OrderDate) as order_Month,
DateName(MONTH,OrderDate) as ORDER_month_NAME
from Sales.Orders
order by OrderDate Desc



/*Date Functions — Question 2 (Easy)

Write a SQL query to retrieve:
1. OrderID
2. OrderDate
3. ShipDate
4. Number of days between OrderDate and ShipDate
From Sales.Orders.

Sort by the number of days in descending order.*/

select 
OrderID,
OrderDate,
ShipDate,
datediff(day,OrderDate,ShipDate) as numberofdates
from Sales.Orders
order by numberofdates desc



/*Date Functions — Question 3 (Medium)
Write a SQL query to retrieve:
1. OrderID
2. OrderDate
3. CreationTime
4. Extract the date part from CreationTime (without the time).
5. Extract the time part from CreationTime (without the date).
From Sales.Orders.

Sort by CreationTime descending.*/


select 
      OrderID,
	  orderdate,
	  creationtime,
	  cast(creationtime as date) Creationdate,
	  convert(time , CreationTime) as CreationTimeonly
from sales.Orders
order by CreationTime desc


/*Date Functions — Question 4 (Medium)
Write a SQL query to retrieve:
1. OrderID
2. OrderDate
3. The first day of the month for each OrderDate.
4. The last day of the month for each OrderDate.
From Sales.Orders.

Sort by OrderDate descending.*/

select 
     orderid,
	 orderdate,
	 Datetrunc(MONTH, orderdate) month_First_day,
	 EOMONTH(orderdate) as month_last_day
	 from sales.Orders
	 ORDER BY OrderDate DESC


/*Write a SQL query to retrieve:
1. OrderID
2. OrderDate
3. ShipDate
4. A new column named ExpectedShipDate, which is 5 days after OrderDate.
5. A new column named DaysLate, calculating how many days the actual ShipDate is after ExpectedShipDate.
From Sales.Orders.

Sort by DaysLate descending.*/

SELECT 
      orderid, 
	  orderdate,
	  shipdate,
	  Dateadd(day, 5, OrderDate) as ExpectedShipDate,
	  datediff(day, Dateadd(day, 5, OrderDate) , shipdate) as DaysLate
from sales.Orders
order by DaysLate desc

/*Date Functions — Question 6 (Medium)

Write a SQL query to retrieve:
1. OrderID
2. OrderDate
3. OrderStatus
4. A new column named OrderMonth in the format YYYY-MM.
From Sales.Orders.

Sort by OrderDate ascending.*/

SELECT
	  orderid,
	  orderdate,
	  orderstatus,
	  format(orderdate, 'yyyy-MM') as OrderMonth
from Sales.Orders
order by OrderDate asc


/*Date Functions — Question 7 (Hard)
Write a SQL query to retrieve:
1. OrderID
2. OrderDate
3. ShipDate
4. OrderStatus
5. A new column named ShippingCategory:
   - Same Day if shipped on the same date as ordered.
   - Next Day if shipped the following day.
   - Within 3 Days if shipped within 3 days.
   - Delayed if shipped after 3 days.
   - Not Shipped if ShipDate is NULL.
From Sales.Orders.

Sort by OrderDate descending.*/

select	
	   orderid,
	   orderdate,
	   shipdate, 
	   orderstatus,
	   case
	   when shipdate is null then 'not shiped'
	   when orderdate = shipdate Then 'Sameday' 
	   when dateadd(day, 1, orderdate) = shipdate Then 'Next day'
	   when dateadd(day, 3, orderdate) >= shipdate then 'Within 3 days' 
	   Else 'Delayed'
	   End as ShippingCategory
FROM SALES.ORDERS
order by OrderDate desc

 

/*Date Functions — Question 8 (Hard)
Write a SQL query to retrieve:
1. OrderID
2. OrderDate
3. ShipDate
4. OrderStatus
5. A new column named ShippingDays that calculates the number of days between OrderDate and ShipDate.
6. A new column named ShippingStatus:
   - Not Shipped if ShipDate is NULL.
   - Fast if shipping takes 1 day or less.
   - Normal if shipping takes between 2 and 5 days.
   - Slow if shipping takes more than 5 days.
From Sales.Orders.

Sort by ShippingDays descending.*/

select 
	orderid,	
	orderdate,
	shipdate,
	orderstatus,
    datediff(DAY, orderdate, shipdate) as ShippingDays, 
	case 
	when shipdate is null then 'not shiped'
	when orderdate = shipdate then 'fast'
	when dateadd(day,5,OrderDate) >= shipdate then 'Normal'
	else 'slow'
	end as ShippingStatus

from sales.Orders
order by ShippingStatus desc       





















