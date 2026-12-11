USE ForteBusDepot;

CREATE TABLE DriverLeave (
    LeaveID     INT          NOT NULL PRIMARY KEY
                IDENTITY(1,1),
    DriverID    VARCHAR(10)  NOT NULL
                REFERENCES Driver(DriverID),
    LeaveStart  DATE         NOT NULL,
    LeaveEnd    DATE         NOT NULL,
    LeaveType   VARCHAR(50)  NOT NULL,
    Reason      VARCHAR(300) NULL,
    ApprovedBy  VARCHAR(100) NOT NULL,
    Status      VARCHAR(20)  NOT NULL DEFAULT 'Approved'
                CHECK (Status IN (
                    'Approved','Cancelled'))
);