USE ForteBusDepot;

CREATE TABLE TripLog (
    TripID            INT IDENTITY(1,1) PRIMARY KEY,
    ShiftID           INT NOT NULL
                      REFERENCES Shift(ShiftID) ON DELETE CASCADE,
    TripNumber        INT NOT NULL,
    StartTime         DATETIME NOT NULL DEFAULT GETDATE(),
    EndTime           DATETIME NULL,
    PassengersBoarded INT NOT NULL DEFAULT 0
                      CHECK (PassengersBoarded >= 0),
    Status            VARCHAR(20) NOT NULL DEFAULT 'In Progress'
                      CHECK (Status IN ('In Progress','Completed'))
);