-- Xom Data · Top 3 highest-value orders
-- Problem: https://xomdata.com/practice/easy-limit-002
-- Solved: 2026-08-17

select order_code, customers, sum (total_amount) as total_amount
from orders
group by order_code, customers

order by sum (total_amount) desc
limit 3
