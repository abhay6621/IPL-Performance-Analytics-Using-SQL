########## dashboard  2 related  quries ###############


CREATE VIEW vw_d2_kpis AS
SELECT
(SELECT COUNT(DISTINCT batsman)
FROM deliveries_updated_ipl_upto_2025) AS Total_Batters,

(SELECT batsman
FROM deliveries_updated_ipl_upto_2025
GROUP BY batsman
ORDER BY SUM(batsman_runs) DESC
LIMIT 1) AS Highest_Run_Scorer;

CREATE VIEW vw_d2_top_run_scorers AS
SELECT
batsman,
SUM(batsman_runs) AS Total_Runs
FROM deliveries_updated_ipl_upto_2025
GROUP BY batsman
ORDER BY Total_Runs DESC;

CREATE VIEW vw_d2_top_four_hitters AS
SELECT
batsman,
COUNT(*) AS Total_Fours
FROM deliveries_updated_ipl_upto_2025
WHERE batsman_runs = 4
GROUP BY batsman
ORDER BY Total_Fours DESC;

CREATE VIEW vw_d2_top_six_hitters AS
SELECT
batsman,
COUNT(*) AS Total_Sixes
FROM deliveries_updated_ipl_upto_2025
WHERE batsman_runs = 6
GROUP BY batsman
ORDER BY Total_Sixes DESC;

CREATE VIEW vw_d2_runs_made_by_team AS
SELECT
batting_team,
SUM(batsman_runs + extras) AS Total_Runs
FROM deliveries_updated_ipl_upto_2025
GROUP BY batting_team
ORDER BY Total_Runs DESC;


CREATE VIEW vw_d2_highest_run_scorer_by_season AS

SELECT
    Season,
    batsman,
    Total_Runs
FROM
(
    SELECT
        Season,
        batsman,
        SUM(batsman_runs) AS Total_Runs,
        RANK() OVER
        (
            PARTITION BY Season
            ORDER BY SUM(batsman_runs) DESC
        ) AS Ranking

    FROM deliveries_updated_ipl_upto_2025

    JOIN matches_updated_ipl_upto_2025
    USING(matchid)

    GROUP BY Season, batsman
) Highest_Run_Scorer

WHERE Ranking = 1;
