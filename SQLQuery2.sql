USE ForteBusDepot;

-- Add IsUsed column to Ticket table
ALTER TABLE Ticket
ADD IsUsed BIT NOT NULL DEFAULT 0;

-- Add UsedOn column to track when it was verified
ALTER TABLE Ticket
ADD UsedOn DATETIME NULL;

-- Add UsedByDriver column
ALTER TABLE Ticket
ADD UsedByDriver VARCHAR(100) NULL;