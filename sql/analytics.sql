USE IPLDB;
GO

-- =========================================
-- TOTAL MATCHES
-- =========================================

SELECT
    COUNT(*) AS Total_Matches
FROM dbo.ipl_matches;

-- =========================================
-- TOP 10 WINNING TEAMS
-- =========================================

SELECT TOP 10

    winner AS Team,

    COUNT(*) AS Total_Wins

FROM dbo.ipl_matches

WHERE winner IS NOT NULL

GROUP BY winner

ORDER BY Total_Wins DESC;

-- =========================================
-- MOST PLAYER OF THE MATCH AWARDS
-- =========================================

SELECT TOP 10

    player_of_match,

    COUNT(*) AS Awards

FROM dbo.ipl_matches

WHERE player_of_match IS NOT NULL

GROUP BY player_of_match

ORDER BY Awards DESC;

-- =========================================
-- TOSS DECISION ANALYSIS
-- =========================================

SELECT

    toss_decision,

    COUNT(*) AS Total_Decisions

FROM dbo.ipl_matches

GROUP BY toss_decision;

-- =========================================
-- MOST MATCHES HOSTED BY CITY
-- =========================================

SELECT TOP 10

    city,

    COUNT(*) AS Total_Matches

FROM dbo.ipl_matches

WHERE city IS NOT NULL

GROUP BY city

ORDER BY Total_Matches DESC;

-- =========================================
-- TEAM WIN ANALYSIS BY SEASON
-- =========================================

SELECT

    season,

    winner,

    COUNT(*) AS Wins

FROM dbo.ipl_matches

WHERE winner IS NOT NULL

GROUP BY
    season,
    winner

ORDER BY
    season,
    Wins DESC;