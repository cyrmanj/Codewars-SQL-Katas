-- Kata: Six Consecutive 'No' Outcomes in Customer Calls
-- Difficulty: 5 kyu
-- Concepts: CTEs, window functions (LAG, SUM OVER, ROW_NUMBER), gaps and islands, 
-- conditional aggregation (CASE), filtering execution order, type casting (::text)
-- Platform: Codewars

with streak_groups as
(
select user_id, outcome, date_of_call,
-- running total increments grp whenever outcome differs
-- from prior row, therefore groups consecutive identical
-- outcomes into the same streak per user
  sum(case when outcome = prev_outcome then 0 
      else 1 end) over (
      partition by user_id order by date_of_call) as grp
from(  
select user_id, outcome, date_of_call,
--use lag to get previous row's outcome chronologically 
--per user onto current row:
lag(outcome) over (partition by user_id
                  order by date_of_call) as prev_outcome
  from calls) as s),
no_calls as(
select user_id, date_of_call, 
-- numbers 'No' calls within each user and unbroken 'No'
-- streak
  row_number() over (partition by user_id, grp
                    order by date_of_call) as rownum
from streak_groups
-- filtered after grp is assigned so 'Yes' calls still
-- break consecutive 'No' streaks
where outcome = 'No')
 
select user_id, date_of_call::text 
from no_calls  
-- keeps only the 6th call in each 'No' streak, a 12th
-- streak gets rownum = 12
where rownum = 6
order by user_id asc, date_of_call asc