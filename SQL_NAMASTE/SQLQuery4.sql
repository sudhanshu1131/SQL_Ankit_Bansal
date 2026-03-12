select MAX(salary) as max_sal from employee
where salary<(select max(salary) from employee)

select * from employee

select dept_id,MAX(salary) as max_sal from employee
where salary<(select max(salary) from employee)
group by dept_id

select * from employee e1 where
EXISTS 
(
	select * from dept d1 where e1.dept_id=d1.dep_id
)

select * from dept


--Q1 1- write a query to produce below output from icc_world_cup table.
--team_name, no_of_matches_played , no_of_wins , no_of_losses
with all_teams as 
(select team_1 as team, case when team_1=winner then 1 else 0 end as win_flag from icc_world_cup
union all
select team_2 as team, case when team_2=winner then 1 else 0 end as win_flag from icc_world_cup)
select team,count(1) as total_matches_played , sum(win_flag) as matches_won,count(1)-sum(win_flag) as matches_lost
from all_teams
group by team

select * from icc_world_cup


select team,count(1) as total_matches_played , sum(win_flag) as matches_won,count(1)-sum(win_flag) as matches_lost
from 
(
select Team_1 as team, case when Team_1=Winner then 1 else 0 end as win_flag from icc_world_cup
UNION ALL
select Team_2 as team, case when Team_2=Winner then 1 else 0 end as win_flag from icc_world_cup
)a
group by team



select team,count(1) as total_matches_played , sum(win_flag) as matches_won,count(1)-sum(win_flag) as matches_lost
from 
(
select Team_1 as team, case when Team_1=Winner then 1 else 0 end as win_flag from matches
UNION ALL
select Team_2 as team, case when Team_2=Winner then 1 else 0 end as win_flag from icc_world_cup
)a
group by team

CREATE TABLE matches (
    match_id INT PRIMARY KEY,
    team1 VARCHAR(10),
    team2 VARCHAR(10),
    winner VARCHAR(10),
    result VARCHAR(10),
    match_date DATE
);
INSERT INTO matches VALUES
(1, 'IND', 'AUS', 'IND', 'WIN', '2024-01-01'),
(2, 'IND', 'ENG', NULL, 'DRAW', '2024-01-03'),
(3, 'IND', 'SA', 'IND', 'WIN', '2024-01-05'),
(4, 'AUS', 'ENG', 'AUS', 'WIN', '2024-01-02'),
(5, 'AUS', 'SA', NULL, 'DRAW', '2024-01-04'),
(6, 'ENG', 'SA', 'ENG', 'WIN', '2024-01-06'),
(7, 'IND', 'NZ', 'NZ', 'WIN', '2024-01-07'),
(8, 'PAK', 'SL', NULL, 'DRAW', '2024-01-08');


select * from matches

select Team,count(1) as Total_Played,sum(wins) as Total_wins,sum(draw) as Total_Draw ,
count(1) -sum(wins) - sum(draw) as Total_Loss ,sum(wins)*2 +sum(draw) as Points 
from(
	select team1 as Team ,case when team1=winner then 1 else 0 end as wins,
	case when result='DRAW' then 1 else 0 end as draw from matches
	union all
	select team2 as Team,case when team2=winner then 1 else 0 end as wins,
	case when result='DRAW' then 1 else 0 end as draw  from matches
) new
group by Team


select * from punch


select e1.emp_name,e2.emp_name from employee_1 e1
join 
employee_1 e2
on e1.manager_id =e2.emp_id


