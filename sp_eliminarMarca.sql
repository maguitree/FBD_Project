CREATE PROCEDURE sp_eliminarMarca
    @Id INT
AS
BEGIN
    DELETE FROM Seguivel WHERE id = @Id;
END