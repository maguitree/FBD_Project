
CREATE OR ALTER PROCEDURE sp_DarLikeComentario
    @IdComentario INT,
    @Username VARCHAR(30)
AS
BEGIN
    IF EXISTS (SELECT 1 FROM GostaDe WHERE username = @Username AND id = @IdComentario)
    BEGIN
        DELETE FROM GostaDe WHERE username = @Username AND id = @IdComentario;
    END
    ELSE
    BEGIN
        INSERT INTO GostaDe (username, id) VALUES (@Username, @IdComentario);
    END
END