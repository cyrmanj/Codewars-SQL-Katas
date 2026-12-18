-- Kata: Number of New Customers per Date
-- Difficulty: 7 kyu
-- Concepts: CTEs (WITH clause), MIN(), COUNT(*), multi-stage GROUP BY, column aliasing, ORDER BY
-- Platform: Codewars
-- Language: PostgreSQL

with first_purchases as
(
select customer_id,
  min(date) as first_purchase_date
  from customer_purchases
  group by customer_id
)
select first_purchase_date as date,
count(*) as num_new_customers
from first_purchases
group by first_purchase_date
order by date asc;
