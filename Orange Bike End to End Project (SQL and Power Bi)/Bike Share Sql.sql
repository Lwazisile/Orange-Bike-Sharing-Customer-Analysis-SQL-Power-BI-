-- Bike Sharing End-to-End Project by Lwazisile Mhlambi

-- Joining the tables (Y0 and Y1) using the union function
select *
from bike_share_yr_0
union all
select *
from bike_share_yr_1;

-- Viewing everything from the cost table
Select *
From cost_table;

-- Combining the 2 tables (Y0 & Y1) together using CTE (common table expression AKA temporary table)
with cte_combination as (
select *
from bike_share_yr_0
union all
select *
from bike_share_yr_1)

-- Checking for all values in the temporary table
select *
from cte_combination;

-- Joining the cost table with the temporary table (Create cte 1st, then join)
with cte_combination as (
select *
from bike_share_yr_0
union all
select *
from bike_share_yr_1)

select *
from cte_combination 
left join cost_table
on cte_combination.yr = cost_table.yr;

-- Now that the tables are joined together, we now select relevant columns and make calculations
with cte_combination as (
select *
from bike_share_yr_0
union all
select *
from bike_share_yr_1)

select dteday, 
season, cte_combination.yr, 
weekday, hr, 
rider_type, 
riders, price, 
COGS, riders * price as revenue,
riders * price - COGS * riders as profit
from cte_combination 
left join cost_table
on cte_combination.yr = cost_table.yr;


