
CREATE PROCEDURE sp_FollowModel
    @Username VARCHAR(30),
    @ModelId INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Check if the user already follows this model
    IF NOT EXISTS (
        SELECT 1 
        FROM Segue
        WHERE Segue.username = @Username
          AND Segue.id = @ModelId
    )
    BEGIN
        INSERT INTO Segue (username, id)
        VALUES (@Username, @ModelId);

        -- Increment likes count
        UPDATE Seguivel
        SET followers = followers + 1
        WHERE id = @ModelId;
    END
END
