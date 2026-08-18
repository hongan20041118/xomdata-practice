-- Xom Data · Active menu sorted by price
-- Problem: https://xomdata.com/practice/easy-orderby-001
-- Solved: 2026-08-18

select dish_name, price
from menu
where status like 'Active'
order by price, dish_name
