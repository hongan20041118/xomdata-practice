-- Xom Data · Booking count per branch
-- Problem: https://xomdata.com/practice/easy-leftjoin-003
-- Solved: 2026-08-16

-- Viết SQL của bạn ở đây
select br.branch_name, count (bk.branch_id ) as num_bookings
from branches as br
left join bookings as bk on br.id=bk.branch_id
group by br.branch_name
order  by br.branch_name
