CREATE OR ALTER PROCEDURE sp_FollowModel
    @Username NVARCHAR(30),
    @ModelId INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Check if already follows
    IF EXISTS (
        SELECT 1 
        FROM Segue
        WHERE Segue.username = @Username
          AND Segue.id = @ModelId
    )
    BEGIN
	-- If follows, unfollow
		DELETE FROM Segue
		WHERE Segue.username = @Username AND Segue.id = @ModelId

        RETURN 0;
    END
    ELSE
    BEGIN
	-- If doesn't follow, follow
        INSERT INTO Segue (username, id)
        VALUES (@Username, @ModelId);

        RETURN 1;
    END
END
