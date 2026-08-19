-- Xom Data · Customer spending per order
-- Problem: https://xomdata.com/practice/medium-join-001
-- Solved: 2026-08-19

select c.full_name, count(o.*) as order_count, sum(total_amount) as total_spending,
 avg(total_amount) as  avg_order_value,
 ROW_NUMBER() over (
    order by sum(total_amount) desc, full_name
 ) spending_rank
from customers as c
left join orders as o on c.id = o.customer_id
group by c.full_name
