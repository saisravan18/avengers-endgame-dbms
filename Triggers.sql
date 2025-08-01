-- TRIGGERS
-- schema/triggers.sql

-- Create table for logging character changes
CREATE TABLE CharacterLog (
    LogID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    CharacterID INT,
    Name VARCHAR2(50),
    Action VARCHAR2(20),
    ChangeTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- AFTER DELETE trigger on Character
CREATE OR REPLACE TRIGGER after_delete_character
AFTER DELETE ON Character
FOR EACH ROW
BEGIN
    INSERT INTO CharacterLog (CharacterID, Name, Action)
    VALUES (:OLD.CharacterID, :OLD.Name, 'Deleted');
END;
/

-- AFTER UPDATE trigger on Character
CREATE OR REPLACE TRIGGER after_update_character
AFTER UPDATE ON Character
FOR EACH ROW
BEGIN
    INSERT INTO CharacterLog (CharacterID, Name, Action)
    VALUES (:NEW.CharacterID, :NEW.Name, 'Updated');
END;
/
