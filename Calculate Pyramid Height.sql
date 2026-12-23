-- Kata: Calculate Pyramid Height
-- Difficulty: 6 kyu
-- Concepts: Recursive CTEs, running total, aggregation
-- Platform: Codewars
-- Language: PostgreSQL

with recursive pyramid as(
-- starting row, layer 1
select n, 1 as layer, 1 as total
from pyramidheight

union all
-- next row
select n, layer + 1, total + (layer+1)*(layer+1) 
from pyramid
where total+(layer+1)*(layer+1) <= n
)
select n, max(layer) as res
from pyramid
group by n
order by n asc;
