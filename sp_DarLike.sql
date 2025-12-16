CREATE OR ALTER PROCEDURE sp_DarLike
    @IdComentario INT,
    @Username VARCHAR(30)
AS
BEGIN
    IF EXISTS (SELECT 1 FROM LikesComentario WHERE username = @Username AND idComentario = @IdComentario)
    BEGIN
        DELETE FROM LikesComentario WHERE username = @Username AND idComentario = @IdComentario;
        
        UPDATE Comentario SET nLikes = nLikes - 1 WHERE idComentario = @IdComentario;
    END
    ELSE
    BEGIN
        INSERT INTO LikesComentario (username, idComentario) VALUES (@Username, @IdComentario);
        
        UPDATE Comentario SET nLikes = nLikes + 1 WHERE idComentario = @IdComentario;
    END
END