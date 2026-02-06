use sourav;
select * from financial_data;
select Name from financial_data as alias;
select UPPER (Name) from financial_data;
select left(Name,3) from financial_data;
select Units_Sold * Sale_Price as Total_Amount
from financial_data;
select * from financial_data where Units_Sold=0;
select ltrim (Segment) from financial_data;
select distinct(Name), char_length(Name) as name_length from financial_data;
select replace(Name, 'a','A') as modified_name from financial_data;
select * from financial_data
order by Name asc
limit 10;
select * from financial_data
order by date desc;
select * from financial_data
where Name in ("Durgesh,","Tejas Murthy Gupta");
select * from financial_data
where Month_Name like 'June';
select Name from financial_data
where Name like ('%a%');
select * from financial_data
where Name like'h%'
And char_length(Name)=7;
select * from financial_data 
where COGS between 100000 and 500000;
select count(*) as count_employees from financial_data
where country = 'France' ;
select count(Name) as full_Name from financial_data 
where Sales between 500000 and 100000 ; 
select count(*),country as count_worker from financial_data  
group by country
order by country desc;
SELECT *
FROM financial_data
WHERE Segment = 'MIDMARKET';
select distinct(Product) as type_count from financial_data  
group by Product;
select  Product from financial_data
where Product <='100';
SELECT name, sales
FROM financial_data
WHERE Sales %2 = 0;
SELECT DISTINCT profit
FROM financial_data
ORDER BY profit DESC
LIMIT 2 OFFSET 0;
select count(*) as count_Not_employees from financial_data
where Country ='France';
select count(Sales) top_two_sales from financial_data
order by Sales 
limit 2 offset 0;
select * from  financial_data
where Sales %3=1;
select count(Product),Product as total_product from financial_data
group by Product;
SELECT Name as Same_Manager
FROM financial_data
GROUP BY Name
HAVING COUNT(*) > 1;
select Name,Segment from financial_data
where Segment  Not In ('Channel Partners');
SELECT count(Product) as Top_Three_product
FROM financial_data 
group by product
order by Product
limit 3 ;
select Name , Sales as total_Sales from financial_data
where Sales;
select avg(Sales),Sales as avg_Salary from financial_data
group by Sales 
order by Sales desc 
limit 1;
SELECT Product, SUM(sales) AS total_purchase
FROM financial_data
GROUP BY Product
HAVING SUM(Sales) > 1000;
SELECT Segment
FROM financial_data
WHERE Segment IN ('SEGMENT - MIDMKT', 'Enterprise')
GROUP BY Segment
HAVING COUNT(DISTINCT segment) = 2;












