-- NESTED, SET, AND CONDITIONAL QUERIES
-- schema/nested_queries.sql

-- IN: Characters from Avengers with artifacts
SELECT Name
FROM Character
WHERE TeamID = (SELECT TeamID FROM Team WHERE Name = 'Avengers')
  AND CharacterID IN (SELECT CurrentHolderID FROM Artifact);

-- NOT IN: Avengers without artifacts
SELECT Name
FROM Character
WHERE TeamID = (SELECT TeamID FROM Team WHERE Name = 'Avengers')
  AND CharacterID NOT IN (SELECT CurrentHolderID FROM Artifact);

-- EXISTS: Teams with members holding artifacts
SELECT Name
FROM Team T
WHERE EXISTS (
    SELECT 1 FROM Character C
    JOIN Artifact A ON C.CharacterID = A.CurrentHolderID
    WHERE C.TeamID = T.TeamID
);

-- NOT EXISTS: Avengers without artifacts (alternative)
SELECT Name
FROM Character C
WHERE C.TeamID = (SELECT TeamID FROM Team WHERE Name = 'Avengers')
  AND NOT EXISTS (
    SELECT 1 FROM Artifact A
    WHERE A.CurrentHolderID = C.CharacterID
);

-- UNION: Characters in 'Avengers' or holding any artifact
SELECT Name FROM Character
WHERE TeamID = (SELECT TeamID FROM Team WHERE Name = 'Avengers')
UNION
SELECT Name FROM Character
WHERE CharacterID IN (SELECT CurrentHolderID FROM Artifact);

-- INTERSECT: Characters in 'Avengers' and hold artifacts (not all DBs support INTERSECT)
SELECT Name FROM Character
WHERE TeamID = (SELECT TeamID FROM Team WHERE Name = 'Avengers')
INTERSECT
SELECT Name FROM Character
WHERE CharacterID IN (SELECT CurrentHolderID FROM Artifact);

-- EXCEPT: Guardians of Galaxy without artifacts
SELECT Name FROM Character
WHERE TeamID = (SELECT TeamID FROM Team WHERE Name = 'Guardians of the Galaxy')
EXCEPT
SELECT Name FROM Character
WHERE CharacterID IN (SELECT CurrentHolderID FROM Artifact);
