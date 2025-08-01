-- CREATE TABLES
-- schema/create_tables.sql

CREATE TABLE Character (
    CharacterID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Role VARCHAR(10),
    Powers VARCHAR(255),
    Status VARCHAR(20),
    EmotionalState VARCHAR(50),
    TeamID INT
);

CREATE TABLE Team (
    TeamID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Mission VARCHAR(200)
);

CREATE TABLE Event (
    EventID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Outcome VARCHAR(255),
    LocationID INT
);

CREATE TABLE Location (
    LocationID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Type VARCHAR(20),
    HistoricalSignificance VARCHAR(200)
);

CREATE TABLE InfinityStone (
    StoneID INT PRIMARY KEY,
    Name VARCHAR(20) NOT NULL,
    Power VARCHAR(255),
    Guardian VARCHAR(50),
    LocationID INT
);

CREATE TABLE Artifact (
    ArtifactID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Purpose VARCHAR(250),
    CurrentHolderID INT
);

CREATE TABLE Timeline (
    TimelineID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    MajorEvents VARCHAR(255),
    BranchOrigin VARCHAR(50)
);
