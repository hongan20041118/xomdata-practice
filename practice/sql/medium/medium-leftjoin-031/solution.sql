-- Xom Data · Candidates not yet interviewed
-- Problem: https://xomdata.com/practice/medium-leftjoin-031
-- Solved: 2026-08-19

select full_name,email,application_date ,
        ROW_NUMBER() over (
            order by application_date , full_name
        ) as queue_position,
    ROUND(
        PERCENT_RANK() OVER (
            ORDER BY application_date, full_name
        ) * 100,2
    ) AS older_than_pct
from candidates as c
left join interviews as i on c.id = i.candidate_id
where  i.id is null
order by queue_position
