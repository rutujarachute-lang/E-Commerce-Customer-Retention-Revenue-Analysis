=============================================================================================
-- Project: E-Commerce Customer Retention & Revenue Analysis (ecommerce_retention_db)
--Author: Rutuja
-- Description: Finalized, recruiter-ready SQL queries ordered logically from
--              executive KPIs to retention, revenue trends, operations,
--              channels, geography, and customer-level insights.
==============================================================================================

USE ecommerce_retention_db;
-- ----------------------------------------------------------------------------------------------
-- 1. Overall KPI Summary 
-- ----------------------------------------------------------------------------------------------
select 
(SELECT COUNT(DISTINCT customer_id) FROM customers) AS total_customers,
    COUNT(order_id) AS total_orders,
    SUM(CASE WHEN LOWER(order_status) = 'delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    ROUND(
        COALESCE(SUM(CASE WHEN LOWER(order_status) = 'delivered' THEN net_sales ELSE 0 END), 0),
        2
    ) AS total_delivered_net_sales,
    ROUND(
        AVG(CASE WHEN LOWER(order_status) = 'delivered' THEN net_sales END),
        2
    ) AS avg_delivered_order_value,
    ROUND(
        SUM(CASE WHEN LOWER(order_status) = 'returned' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(order_id), 0),
        2
    ) AS return_rate_pct
FROM orders;

-- ----------------------------------------------------------------------------------------------------
-- 2. Customer Segment Retention & Delivered Net Sales
-- ----------------------------------------------------------------------------------------------------
select
       c.customer_segment,
       count(distinct c.customer_id) as customer_count,
       round(count(distinct c.customer_id) * 100.0 / (select count(distinct customer_id) from customers),
       2
      ) as customer_share_pct,
      count(o.order_id) as total_orders,
      round(
		coalesce(
            sum(case when o.order_status = 'delivered' then o.net_sales else 0 end),
            0
            ),
            2
           ) as total_delivered_net_sales
           from customers as c
           left join orders as o
           on c.customer_id = o.customer_id
           group by c. customer_segment
       order by total_delivered_net_sales desc;

-- ------------------------------------------------------------------------------------------------------------
-- 3. Monthly Trend (Date — Delivered Net Sales)
-- ------------------------------------------------------------------------------------------------------------
select
       date_format(order_date,'%Y-%m') as order_month,
     count(order_id) as delivered_id,
     round(sum(net_sales), 2) as total_delivered_net_sales
     from orders 
     where order_status = 'delivered'
     group by order_month
     order by order_month;

-- -------------------------------------------------------------------------------------------------------------
-- 4. Order Status Breakdown
-- -------------------------------------------------------------------------------------------------------------
select
       order_status,
       count(order_id) as total_order,
       round(count(order_id) *100.0 / sum(count(order_id)) over (), 2) as order_share_pct
       from orders
       where order_status in ('delivered', 'returned', 'cancelled', 'shipped')
       group by order_status
       order by total_order desc;

-- -------------------------------------------------------------------------------------------------------------
-- 5. Category Performance (Volume, Sales & Return Risk)
-- ------------------------------------------------------------------------------------------------------------
select
      category,
      count(order_id) as total_order,
      round(sum(if (order_status = 'delivered', net_sales, 0)), 2) as delivered_net_sales,
      sum(order_status = 'returned') as returned_orders,
      round(sum(order_status = 'returned') * 100.0 / count(order_id), 2) as return_rate_pct
      from orders
      group by category
      order by delivered_net_sales;

-- -------------------------------------------------------------------------------------------------------------
-- 6. Payment Method Performance (delivered orders)
-- -------------------------------------------------------------------------------------------------------------
 select
        payment_mode,
        count(order_id) as delivered_order,
        round(sum(net_sales),2) as total_net_sales,
        round (avg(net_sales),2) as avg_order_value,
        round(count(order_id) * 100.0 / sum(count(order_id)) over (), 2) as each_order_pct
        from orders
        where order_status = 'delivered'
        group by payment_mode
        order by total_net_sales;

-- ---------------------------------------------------------------------------------------------------------------
-- 7. Acquisition Channel Performance (Delivered Net Sales)
-- ---------------------------------------------------------------------------------------------------------------
select 
          c.acquisition_channel,
          count(o.order_id) as delivered_order,
          round(sum(o.net_sales),2) as delivered_net_sales
          from orders o
          inner join customers c
          on  o.customer_id =  c.customer_id
          where o.order_status = 'delivered'
          group by c.acquisition_channel
          order by delivered_net_sales desc;

-- ----------------------------------------------------------------------------------------------------------------
-- 8. Which region and category combinations generate the highest delivered net_sales and profit_amount?
-- ---------------------------------------------------------------------------------------------------------------
-- select 
    c.region,
    o.category,
    count(o.order_id) as delivered_orders,
    round(sum(o.net_sales), 2) as delivered_net_sales,
    round(sum(o.profit_amount), 2) as delivered_profit
from orders o
inner join customers c
    on o.customer_id = c.customer_id
where o.order_status = 'delivered'
group by c.region, o.category
order by delivered_net_sales desc;

select
    c.region,
    o.category,
    count(o.order_id) as delivered_orders,
    round(sum(o.net_sales), 2) as delivered_net_sales,
    round(sum(o.profit_amount), 2) as delivered_profit
from orders o
inner join customers c
    on o.customer_id = c.customer_id
where o.order_status = 'Delivered'
group by c.region, o.category
order by delivered_profit desc;

-- -----------------------------------------------------------------------------------------------------------------------
-- 9. City-wise Sales Performance (Delivered Orders)
-- -----------------------------------------------------------------------------------------------------------------------
select
       c.city,
       count(o.order_id) as delivered_orders,
       round(sum(o.net_sales), 2) as total_delivered_net_sales
       from customers c
       inner join orders o
       on c.customer_id = o.customer_id
       where o.order_status = 'delivered'
       group by c.city 
       order by total_delivered_net_sales desc;

-- -------------------------------------------------------------------------------------------------------------------
-- 10. Top Customers (Delivered Net Sales)
-- -------------------------------------------------------------------------------------------------------------------
 select
          c.customer_id,
          count(o.order_id) as delivered_order,
          round(sum(o.net_sales), 2) as delivered_net_sales
          from orders o
          inner join customers c 
          on o.customer_id = c.customer_id
          where o.order_status = 'delivered'
          group by c.customer_id
          order by delivered_net_sales desc
          limit 5;
 =======================================================================================================================         

       