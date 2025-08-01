-- INSERT DATA
-- schema/insert_data.sql

-- Characters
INSERT INTO Character (CharacterID, Name, Role, Powers, Status, EmotionalState, TeamID) VALUES
(1, 'Iron Man', 'Hero', 'Genius Inventor, Suit of Armor', 'Alive', 'Determined', 1),
(2, 'Captain America', 'Hero', 'Super Soldier', 'Alive', 'Courageous', 1),
(3, 'Thor', 'Hero', 'God of Thunder', 'Alive', 'Grieving', 1),
(4, 'Black Widow', 'Hero', 'Master Spy', 'Deceased', 'Sacrificial', 1),
(5, 'Hawkeye', 'Hero', 'Master Archer', 'Alive', 'Vengeful', 1),
(6, 'Thanos', 'Villain', 'Super Strength, Infinity Stones', 'Deceased', 'Imposing', NULL),
(7, 'Hulk', 'Hero', 'Super Strength, Smart Hulk', 'Alive', 'Resolved', 1);

-- Teams
INSERT INTO Team (TeamID, Name, Mission) VALUES
(1, 'Avengers', 'Protect the World'),
(2, 'Guardians of the Galaxy', 'Guard the Galaxy'),
(3, 'Black Order', 'Assist Thanos'),
(4, 'Revengers', 'Defeat Hela'),
(5, 'Asgardians of the Galaxy', NULL),
(6, 'SHIELD', 'Global Security'),
(7, 'Defenders', 'Protect NYC');

-- Locations
INSERT INTO Location (LocationID, Name, Type, HistoricalSignificance) VALUES
(1, 'Earth', 'Planet', 'Home to the Avengers'),
(2, 'New York', 'City', 'Location of first major battle'),
(3, 'Wakanda', 'Country', 'Final stand against Thanos in Infinity War'),
(4, 'Titan', 'Planet', 'Thanos home planet'),
(5, 'Vormir', 'Planet', 'Location of the Soul Stone'),
(6, 'Asgard', 'Realm', 'Thor''s home realm destroyed in Ragnarok'),
(7, 'Morag', 'Planet', 'Location of the Power Stone');

-- Events
INSERT INTO Event (EventID, Name, Outcome, LocationID) VALUES
(1, 'The Snap', 'Half of life erased', 1),
(2, 'Battle of New York', 'Avengers Victory', 2),
(3, 'Time Heist', 'Infinity Stones retrieved', 1),
(4, 'Battle of Wakanda', 'Victory for Thanos', 3),
(5, 'Battle of Titan', 'Thanos Victory', 4),
(6, 'Final Battle', 'Avengers Victory', 1),
(7, 'Resurrection Snap', 'Dusted return to life', 1);

-- Infinity Stones
INSERT INTO InfinityStone (StoneID, Name, Power, Guardian, LocationID) VALUES
(1, 'Time', 'Controls Time', 'Doctor Strange', 2),
(2, 'Space', 'Manipulates Space', 'S.H.I.E.L.D.', 2),
(3, 'Reality', 'Alters Reality', 'The Collector', 6),
(4, 'Power', 'Enhances Physical Strength', 'Nova Corps', 7),
(5, 'Mind', 'Controls Minds', 'Vision', 2),
(6, 'Soul', 'Controls Souls', 'Red Skull', 5),
(7, 'Space (Tesseract)', 'Opens portals', 'Loki', 6);

-- Artifacts
INSERT INTO Artifact (ArtifactID, Name, Purpose, CurrentHolderID) VALUES
(1, 'Mjolnir', 'Thor’s Hammer', 3),
(2, 'Infinity Gauntlet', 'Holds all Infinity Stones', 6),
(3, 'Stormbreaker', 'Thor’s new weapon', 3),
(4, 'Arc Reactor', 'Power source for Iron Man suit', 1),
(5, 'Captain America’s Shield', 'Protective shield', 2),
(6, 'Nano Gauntlet', 'Used to reverse the Snap', 1),
(7, 'Ant-Man’s Suit', 'Enables size manipulation', 1);

-- Timelines
INSERT INTO Timeline (TimelineID, Name, MajorEvents, BranchOrigin) VALUES
(1, '2012 Timeline', 'Battle of New York', 'Original Timeline'),
(2, '2014 Timeline', 'Thanos rises', 'Original Timeline'),
(3, '2018 Timeline', 'Thanos performs the Snap', 'Original Timeline'),
(4, '2023 Timeline', 'Final Battle and Tony''s Sacrifice', 'Original Timeline'),
(5, '1970 Timeline', 'Avengers retrieve Tesseract', 'Original Timeline'),
(6, 'Asgard 2013 Timeline', 'Thor retrieves Reality Stone', 'Original Timeline'),
(7, '2014 Nebula Timeline', 'Thanos discovers the plan', 'Original Timeline');
