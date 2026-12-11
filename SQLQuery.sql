USE ForteBusDepot;

CREATE TABLE ServiceAlerts (
    AlertID      INT          NOT NULL PRIMARY KEY
                 IDENTITY(1,1),
    RouteID      VARCHAR(5)   NULL
                 REFERENCES Route(RouteID),
    AlertType    VARCHAR(50)  NOT NULL,
    AlertMessage VARCHAR(500) NOT NULL,
    PostedBy     VARCHAR(100) NOT NULL,
    PostedOn     DATETIME     NOT NULL DEFAULT GETDATE(),
    IsActive     BIT          NOT NULL DEFAULT 1
);