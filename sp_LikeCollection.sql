CREATE OR ALTER PROCEDURE sp_LikeCollection
	@Username NVARCHAR(30),
	@CollectionId INT
AS
BEGIN
	SET NOCOUNT ON;

	IF EXISTS(
		SELECT 1
		FROM GostaDe
		WHERE GostaDe.username = @Username AND GostaDe.id = @CollectionId
		)
	BEGIN
		DELETE FROM GostaDe
		WHERE GostaDe.username = @Username AND GostaDe.id = @CollectionId

		RETURN 0;
	END

	ELSE

	BEGIN
		INSERT INTO GostaDe (GostaDe.username, GostaDe.id) VALUES
		(@Username, @CollectionId)

		RETURN 1;
	END
END