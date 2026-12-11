USE ForteBusDepot;

SELECT a.ShiftID AS ShiftA, b.ShiftID AS ShiftB, a.DriverID, a.ShiftDate,
       a.ShiftStart AS StartA, a.ShiftEnd AS EndA,
       b.ShiftStart AS StartB, b.ShiftEnd AS EndB
FROM Shift a
JOIN Shift b ON a.DriverID = b.DriverID
            AND a.ShiftDate = b.ShiftDate
            AND a.ShiftID < b.ShiftID
            AND a.ShiftStart < b.ShiftEnd
            AND b.ShiftStart < a.ShiftEnd;