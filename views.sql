-- VIEWS
-- schema/views.sql

-- View: CharacterDetails
CREATE VIEW CharacterDetails AS
SELECT C.CharacterID, C.Name AS CharacterName, C.Role, C.Powers, C.Status, C.EmotionalState,
       T.Name AS TeamName, T.Mission AS TeamMission
FROM Character C
LEFT JOIN Team T ON C.TeamID = T.TeamID;

-- View: EventSummary
CREATE VIEW EventSummary AS
SELECT E.EventID, E.Name AS EventName, E.Outcome,
       L.Name AS LocationName, L.Type AS LocationType
FROM Event E
JOIN Location L ON E.LocationID = L.LocationID;

-- View: InfinityStoneLocations
CREATE VIEW InfinityStoneLocations AS
SELECT S.StoneID, S.Name AS StoneName, S.Power, S.Guardian,
       L.Name AS CurrentLocation, L.Type AS LocationType
FROM InfinityStone S
JOIN Location L ON S.LocationID = L.LocationID;

-- View: ArtifactUsage
CREATE VIEW ArtifactUsage AS
SELECT A.ArtifactID, A.Name AS ArtifactName, A.Purpose, C.Name AS CurrentHolder
FROM Artifact A
LEFT JOIN Character C ON A.CurrentHolderID = C.CharacterID;

-- View: TeamMissions
CREATE VIEW TeamMissions AS
SELECT T.TeamID, T.Name AS TeamName, T.Mission, C.Name AS TeamMember
FROM Team T
JOIN Character C ON T.TeamID = C.TeamID;
