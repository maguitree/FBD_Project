CREATE PROCEDURE sp_eliminarEvento
    @IdEvento INT,
    @IdMarca INT
AS
BEGIN
    DELETE FROM Evento WHERE idEvento = @IdEvento AND idMarca = @IdMarca;
END