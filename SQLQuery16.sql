CREATE TRIGGER trg_Shift_NoDoubleBooking
ON Shift
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Same driver, same date, overlapping times
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Shift s ON s.DriverID  = i.DriverID
                    AND s.ShiftDate = i.ShiftDate
                    AND s.ShiftID  <> i.ShiftID
                    AND s.ShiftStart < i.ShiftEnd
                    AND i.ShiftStart < s.ShiftEnd)
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50001, 'This driver already has a shift that overlaps this date and time.', 1;
    END

    -- 2. Shift falls inside approved leave
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN DriverLeave l ON l.DriverID = i.DriverID
                          AND l.Status = 'Approved'
                          AND i.ShiftDate BETWEEN l.LeaveStart AND l.LeaveEnd)
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50002, 'This driver is on approved leave on that date.', 1;
    END
END;