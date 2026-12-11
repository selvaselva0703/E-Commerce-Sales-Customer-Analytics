create database e_commerce_analysis;
use e_commerce_analysis;
select * from customers 
limit 10;
select * from orders
limit 10;
select  * from monthly_revenue 
limit 10;
select *from product_summary
limit 10;

-- 1. Sales performance analysis
-- Q1. Which countries generate the highest revenue?
select c.country,round(sum(o.total_amount_usd),2) as Revenue
from customers c
join orders o on c.customer_id=o.customer_id
group by country
order by sum(total_amount_usd) desc;

-- Q2. Which month generates the highest revenue?
select year,month, sum(revenue_usd) as Monthly_Revenue
from monthly_revenue
group by year,month 
order by Monthly_Revenue desc;

-- Q3. What is the monthly revenue growth percentage?
WITH monthly_sales AS (SELECT year, month, SUM(revenue_usd) AS Revenue
    FROM monthly_revenue
    GROUP BY year, month),
sales_growth AS (SELECT year, month,Revenue, LAG(Revenue) OVER (ORDER BY year, month) AS previous_revenue
    FROM monthly_sales)
SELECT year,month,Revenue AS current_revenue,previous_revenue,(Revenue - previous_revenue) / NULLIF(previous_revenue, 0) * 100 AS growth_percentage
FROM sales_growth
ORDER BY year, month;

-- 2. Product performance analysis
-- Q4. What are the top 10 products by revenue?
select product_name , sum(total_revenue_usd) as Revenue
from product_summary
group by product_name
order by Revenue desc
limit 10;

-- Q5. Which categories generate the highest revenue?
select category,SUM(total_orders) AS total_orders,round(sum(total_revenue_usd),2) as Revenue
from product_summary
group by category 
order by Revenue desc;

-- Q6. Which products have the highest return rate?
select product_name,return_rate
from product_summary
order by return_rate desc;

-- 3. Customer behaviour analysis
-- Q7. Which membership tier generates the highest revenue?
select c.membership_tier,count(distinct c.customer_id) as total_orders,round(sum(o.total_amount_usd),2) as Revenue
from customers c
join orders o on c.customer_id=o.customer_id
group by c.membership_tier
order by Revenue desc;

-- Q8. Who are the top 10 customers by total spending?
select customer_id,sum(total_spend_usd) as total_spending
from customers 
group by customer_id
order by sum(total_spend_usd) desc
limit 10;

SELECT c.customer_id,c.country,c.membership_tier,COUNT(o.order_id) AS total_orders,ROUND(SUM(o.total_amount_usd), 2) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.country,c.membership_tier
ORDER BY total_spending DESC
LIMIT 10;

-- Q9. Which acquisition channel brings the most customers?
select acquisition_channel,count(*)as total_customers
from customers
group by acquisition_channel
order by 2 desc;

-- 5. Advanced customer analysis
-- Q10. Find customers who have placed more than 10 orders.
select customer_id,COUNT(*) AS total_orders,ROUND(SUM(total_amount_usd), 2) AS total_spending
from orders
group by customer_id
having COUNT(*) > 10
order by total_orders DESC;

-- Q11. Rank the top 3 products in each category by revenue.
with product_ranking as (select category, product_name, total_revenue_usd,
dense_rank() over(partition by category order by total_revenue_usd desc) as product_rank
from product_summary)
select* 
from product_ranking
where product_rank <= 3;

-- Q12. Which customers have not purchased recently?
select customer_id,country,days_since_last_purchase,total_spend_usd
from customers
where days_since_last_purchase > 90
order by days_since_last_purchase desc;
