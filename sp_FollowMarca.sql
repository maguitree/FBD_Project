CREATE OR ALTER PROCEDURE sp_FollowMarca
    @Username NVARCHAR(30),
    @MarcaId INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Check if already follows
    IF EXISTS (
        SELECT 1 
        FROM Segue
        WHERE Segue.username = @Username
          AND Segue.id = @MarcaId
    )
    BEGIN
	-- If follows, unfollow
		DELETE FROM Segue
		WHERE Segue.username = @Username AND Segue.id = @MarcaId

    END
    ELSE
    BEGIN
	-- If doesn't follow, follow
        INSERT INTO Segue (username, id)
        VALUES (@Username, @MarcaId);


        RETURN 1;
    END
END
