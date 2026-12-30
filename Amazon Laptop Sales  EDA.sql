-- created ecommerce databse to do some Exploratory Data Analysis(EDA).
-- EDA is the process of analyzing and summarizing data to undestand.
create database ecommerce;
-- Now we need use ecommerce database
use ecommerce;
-- I have created amazonsales table using  different datatypes to insert different data.alter
CREATE TABLE amazonsales (
    brand VARCHAR(100),
    model VARCHAR(150),
    screen_size VARCHAR(50),
    color VARCHAR(50),
    harddisk VARCHAR(50),
    cpu VARCHAR(100),
    ram VARCHAR(20),
    os VARCHAR(50),
    graphics VARCHAR(50),
    rating DECIMAL(3,2),
    price DECIMAL(10,2),
    sale_product_count INT,
    total_sales DECIMAL(12,2),
    available_stock INT
);
-- 1. showes all columns and all rows from the table
select * from amazonsales;

-- 2. How many total records are in the dataset?
select count(*) from amazonsales;

-- 3 What are the unique brands available?
select distinct brand from amazonsales;

-- 4 What are the unique models available?
select distinct model from amazonsales;

-- 5 What are the unique color available?
select distinct color from amazonsales;

-- 6 What are the unique cpu available?
select distinct cpu from amazonsales;

-- 7 what are the top 5  low available stock ?
select * from amazonsales 
order by available_stock asc
limit 5;

-- 8 what are the top 5  high available stock ?
select * from amazonsales 
order by available_stock desc
limit 5;

-- 9 sales count from each brand and with different models?
select brand , model ,sum(sale_product_count) as sales_count  from amazonsales
group by brand ,model
order by sales_count desc;

-- 10  What are the unique graphics and  available stock ?
select distinct graphics , count(available_stock ) as count_stock from amazonsales
group by graphics
order by count_stock desc;

-- 11 How many models per brand?
select brand ,count(model) as model_count from amazonsales
group by  brand
order by model_count desc;

-- 12 What is the average price of product?
select avg(price) as avg_price from amazonsales;

-- 13 What is the minimum and maximum price?
select min(price) as min_price , max(price) as max_price from amazonsales;


-- 14 Top 5 most expensive model?
select brand ,model, price from amazonsales 
order by price desc
limit 5;

-- 15 Top 5 selling colors?
select color, count(color) as color_count from amazonsales
group by color 
order by color_count desc
limit 5;

-- 16 Average rating per brand
select brand , avg(rating) as avg_rating from amazonsales 
group by brand
order by avg_rating desc;

-- 17  Model having price greater then avgrage price of the models?
select model , price from amazonsales 
where price > (select avg(price) from amazonsales);

-- 18 Total sales by brand
select brand , sum(total_sales) as total_brand_sales from amazonsales
group by brand 
order by total_brand_sales desc;

-- 19 brand with low stock (< 100)
select brand ,available_stock from amazonsales 
where available_stock < 100;

-- 20 Count of model by RAM 
select ram , count(model) as model_count from amazonsales
group by ram
order by model_count desc;

-- 21 Which brand has the highest average price?
select brand ,avg(price) as high_avg from amazonsales
group by brand 
order by high_avg desc
limit 1;

-- 22 Top selling models?
select model , sum(total_sales) as top_selling_models  from amazonsales 
group by model
order by  top_selling_models desc
limit 10;

-- 23 Brand sales percentage?
Select brand,
    SUM(total_sales) * 100.0 / 
    (select SUM(total_sales) from  amazonsales) as sales_percentage
from amazonsales
group by brand
order by sales_percentage desc;

-- 24 Check for invalid ratings (outside 0–5)?
select  *
from amazonsales
where  rating < 0 or rating > 5;

-- 25 Revenue per product (price × units sold)?
select model, sale_product_count ,price*sale_product_count as estimated_revenue
from amazonsales 
order by estimated_revenue desc
limit 10;

-- 26 Which operating system is most common?
select os , count(*) as count_os from amazonsales 
group by os
order by count_os desc;

-- 27 Do higher RAM products have better ratings?
select ram , round(avg(rating),1) as avg_rating , count(*) as product_count from amazonsales 
group by ram
order by ram desc;

-- 29 Total sales of each model?
select brand , model ,
sum(total_sales) over(partition by model ) as total_sales_model from amazonsales;

-- 30 Top model within each brand (by sales)?
select  * from (
    select *,row_number() over (partition by  brand order by sale_product_count desc) as rn
    from  amazonsales) t
where rn = 1;

-- 31 Running total of sales by brand?
select brand,model,total_sales,
    SUM(total_sales) OVER (PARTITION BY brand ORDER BY total_sales DESC) AS running_sales
FROM amazonsales;

