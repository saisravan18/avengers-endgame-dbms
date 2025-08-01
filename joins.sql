-- JOINS
-- schema/joins_queries.sql

-- Inner Join: Event and Location
SELECT E.Name AS EventName, E.Outcome, L.Name AS LocationName, L.Type AS LocationType
FROM Event E
INNER JOIN Location L ON E.LocationID = L.LocationID;

-- Left Join: Characters and Artifacts
SELECT C.Name AS CharacterName, A.Name AS ArtifactName, A.Purpose
FROM Character C
LEFT JOIN Artifact A ON C.CharacterID = A.CurrentHolderID;

-- Right Join: Artifacts and Characters
SELECT C.Name AS CharacterName, C.Role, A.Name AS ArtifactName, A.Purpose
FROM Artifact A
RIGHT JOIN Character C ON A.CurrentHolderID = C.CharacterID;

-- Full Outer Join: Events and Locations (for platforms that support it)
SELECT E.Name AS EventName, E.Outcome, L.Name AS LocationName, L.Type AS LocationType
FROM Event E
FULL OUTER JOIN Location L ON E.LocationID = L.LocationID;
