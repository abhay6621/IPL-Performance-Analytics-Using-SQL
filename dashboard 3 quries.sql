########  sql quries for dashboard 3 #######

CREATE VIEW vw_d3_kpis AS

SELECT

(SELECT COUNT(DISTINCT bowler)
FROM deliveries_updated_ipl_upto_2025) AS Total_Bowlers,

(SELECT COUNT(player_dismissed)
FROM deliveries_updated_ipl_upto_2025) AS Total_Wickets,

(SELECT SUM(iswide)
FROM deliveries_updated_ipl_upto_2025) AS Total_Wides,

(SELECT SUM(isnoball)
FROM deliveries_updated_ipl_upto_2025) AS Total_NoBalls;


CREATE VIEW vw_d3_top_wicket_takers AS
SELECT
bowler,
COUNT(player_dismissed) AS Total_Wickets
FROM deliveries_updated_ipl_upto_2025
WHERE player_dismissed IS NOT NULL
GROUP BY bowler
ORDER BY Total_Wickets DESC;

CREATE VIEW vw_d3total_wickets_taken_by_team AS

SELECT
bowling_team,
COUNT(player_dismissed) AS Total_Wickets
FROM deliveries_updated_ipl_upto_2025
WHERE player_dismissed IS NOT NULL
GROUP BY bowling_team
ORDER BY Total_Wickets DESC;

CREATE VIEW vw_d3_runs_given_away AS
SELECT
    bowler,
    SUM(batsman_runs + extras) AS Runs_Conceded
FROM deliveries_updated_ipl_upto_2025
GROUP BY bowler
ORDER BY Runs_Conceded DESC;

CREATE VIEW vw_d3_over_in_which_most_wickets_are_taken AS
SELECT
    `over`,
    COUNT(player_dismissed) AS Total_Wickets
FROM deliveries_updated_ipl_upto_2025
WHERE player_dismissed IS NOT NULL
GROUP BY `over`
ORDER BY `over`;

CREATE VIEW vw_d3_extras_by_team AS

SELECT
bowling_team,
SUM(extras) AS Total_Extras
FROM deliveries_updated_ipl_upto_2025
GROUP BY bowling_team
ORDER BY Total_Extras DESC;