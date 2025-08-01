-- CURSORS
-- schema/cursors.sql

-- Cursor to Retrieve Characters and Teams
DECLARE
    CURSOR character_team_cursor IS
    SELECT C.Name AS CharacterName, T.Name AS TeamName
    FROM Character C
    JOIN Team T ON C.TeamID = T.TeamID;

    v_character_name VARCHAR2(50);
    v_team_name VARCHAR2(50);
BEGIN
    OPEN character_team_cursor;
    LOOP
        FETCH character_team_cursor INTO v_character_name, v_team_name;
        EXIT WHEN character_team_cursor%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Character: ' || v_character_name || ', Team: ' || v_team_name);
    END LOOP;
    CLOSE character_team_cursor;
END;
/

-- Cursor to List Avengers without Artifacts
DECLARE
    CURSOR avengers_without_artifacts_cursor IS
    SELECT C.Name FROM Character C
    WHERE C.TeamID = (SELECT TeamID FROM Team WHERE Name = 'Avengers')
    AND C.CharacterID NOT IN (SELECT CurrentHolderID FROM Artifact);

    v_character_name VARCHAR2(50);
BEGIN
    OPEN avengers_without_artifacts_cursor;
    LOOP
        FETCH avengers_without_artifacts_cursor INTO v_character_name;
        EXIT WHEN avengers_without_artifacts_cursor%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Avenger without artifact: ' || v_character_name);
    END LOOP;
    CLOSE avengers_without_artifacts_cursor;
END;
/
