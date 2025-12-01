CREATE PROCEDURE sp_eliminarEstilista
	@Id INT
AS
BEGIN
	DELETE FROM Seguivel WHERE id = @Id;
END
