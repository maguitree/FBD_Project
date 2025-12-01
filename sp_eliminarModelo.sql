CREATE PROCEDURE sp_eliminarModelo
    @Id INT
AS
BEGIN
    DELETE FROM Seguivel WHERE id = @Id;
END