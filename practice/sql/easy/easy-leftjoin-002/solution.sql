-- Xom Data · Total spend per member
-- Problem: https://xomdata.com/practice/easy-leftjoin-002
-- Solved: 2026-08-18

-- Viết SQL của bạn ở đây
select m.member_name, coalesce (sum (amount) ,0) as total_spent
from members as m
left join bills as b on b.member_id=m.id
group by m.member_name
order by m.member_name
