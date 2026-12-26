use cricket_db;


################# dashboard 1 related quries #########

CREATE VIEW vw_d1_match_kpis AS
SELECT
    COUNT(*) AS Total_Matches,
    COUNT(DISTINCT Season) AS Total_Seasons,
    COUNT(DISTINCT City) AS Total_Cities,
    COUNT(DISTINCT Venue) AS Total_Venues
FROM matches_updated_ipl_upto_2025;

CREATE VIEW vw_d1_delivery_kpis AS
SELECT
    SUM(batsman_runs + extras) AS Total_Runs,
    COUNT(CASE WHEN batsman_runs = 4 THEN 1 END) AS Total_Fours,
    COUNT(CASE WHEN batsman_runs = 6 THEN 1 END) AS Total_Sixes,
    COUNT(player_dismissed) AS Total_Wickets
FROM deliveries_updated_ipl_upto_2025;

CREATE VIEW vw_d1_total_teams AS
SELECT COUNT(*) AS Total_Teams
FROM
(
    SELECT team1 AS Team
    FROM matches_updated_ipl_upto_2025

    UNION

    SELECT team2
    FROM matches_updated_ipl_upto_2025
) Teams;

CREATE VIEW vw_d1_matches_by_season AS
SELECT
    Season,
    COUNT(*) AS Matches_Played
FROM matches_updated_ipl_upto_2025
GROUP BY Season;

CREATE VIEW vw_d1_matches_won AS
SELECT
    Winner,
    COUNT(*) AS Matches_Won
FROM matches_updated_ipl_upto_2025
WHERE Winner IS NOT NULL
GROUP BY Winner;

CREATE VIEW vw_d1_matches_by_city AS
SELECT
    City,
    COUNT(*) AS Matches
FROM matches_updated_ipl_upto_2025
WHERE City IS NOT NULL
GROUP BY City;

CREATE VIEW vw_d1_player_of_match AS
SELECT
    player_of_match,
    COUNT(*) AS Awards
FROM matches_updated_ipl_upto_2025
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match;

CREATE VIEW vw_d1_matches_by_venue AS
SELECT
    Venue,
    COUNT(*) AS Matches
FROM matches_updated_ipl_upto_2025
GROUP BY Venue;

CREATE VIEW vw_d1_toss_decision AS
SELECT
    toss_decision,
    COUNT(*) AS Total
FROM matches_updated_ipl_upto_2025
GROUP BY toss_decision;

CREATE VIEW vw_d1_team_list AS
SELECT team1 AS Team
FROM matches_updated_ipl_upto_2025

UNION

SELECT team2
FROM matches_updated_ipl_upto_2025;









