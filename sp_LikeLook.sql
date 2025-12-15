CREATE OR ALTER PROCEDURE sp_LikeLook 
	@Username NVARCHAR(30),
	@LookId INT
AS
BEGIN
	SET NOCOUNT ON;

	IF EXISTS(
		SELECT 1
		FROM GostaDe
		WHERE GostaDe.username = @Username AND GostaDe.id = @LookId
		)
	BEGIN
		DELETE FROM GostaDe
		WHERE GostaDe.username = @Username AND GostaDe.id = @LookId

		RETURN 0;
	END

	ELSE

	BEGIN
		INSERT INTO GostaDe (GostaDe.username, GostaDe.id) VALUES
		(@Username, @LookId)

		RETURN 1;
	END
END