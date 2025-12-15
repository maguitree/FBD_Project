CREATE OR ALTER PROCEDURE sp_FollowStylist
    @Username NVARCHAR(30),
    @StylistId INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Check if already follows
    IF EXISTS (
        SELECT 1 
        FROM Segue
        WHERE Segue.username = @Username
          AND Segue.id = @StylistId
    )
    BEGIN
	-- If follows, unfollow
		DELETE FROM Segue
		WHERE Segue.username = @Username AND Segue.id = @StylistId

        RETURN 0;
    END
    ELSE
    BEGIN
	-- If doesn't follow, follow
        INSERT INTO Segue (username, id)
        VALUES (@Username, @StylistId);

        RETURN 1;
    END
END
