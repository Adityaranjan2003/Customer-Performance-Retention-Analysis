create database customer_behavior_revenue_Intelligence;

Use customer_behavior_revenue_Intelligence;

select * from mytable;

#total number of customers
select count(*) from mytable;

#avg spent per customer
select round(avg(`Total Spend`),2) as total_spend
from mytable;

#revenue by membership type
select `Membership Type`,
round(sum(`Total Spend`),2) as total_spend
from mytable
group by `Membership Type`
order by total_spend desc;

#customer by churn risk
select `Churn Risk` , count(*) as customers
from mytable
group by `Churn Risk`;

#discount impact on spending
select `Discount Applied` , round(avg(`Total Spend`),2) from mytable group by `Discount Applied`;

#satisfaction level vs spend
select `Satisfaction Level` , round(avg(`Total Spend`),2) as avg_spend from mytable group by `Satisfaction Level`;

#percentage of high churn customers
select round(sum(case when `Churn Risk` ='High' then 1 else 0 end ) * 100 / count(*),2) as high_churn_customers from mytable;
