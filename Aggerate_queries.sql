-- AGGREGATE QUERIES
-- schema/aggregate_queries.sql

-- Count Characters by Status
SELECT Status, COUNT(*) AS CharacterCount
FROM Character
GROUP BY Status;

-- Average Emotional State Length by Role
SELECT Role, AVG(LENGTH(EmotionalState)) AS AvgEmotionLength
FROM Character
GROUP BY Role;

-- Max and Min CharacterID with Name
SELECT CharacterID, Name
FROM Character
WHERE CharacterID = (SELECT MAX(CharacterID) FROM Character)
   OR CharacterID = (SELECT MIN(CharacterID) FROM Character);

-- Count Members in Each Team with Names
SELECT T.Name AS TeamName, COUNT(C.CharacterID) AS TeamSize, GROUP_CONCAT(C.Name) AS Members
FROM Team T
JOIN Character C ON T.TeamID = C.TeamID
GROUP BY T.TeamID;

-- Group Events by Outcome
SELECT Outcome, COUNT(*) AS OutcomeCount, GROUP_CONCAT(Name) AS Events
FROM Event
GROUP BY Outcome;
