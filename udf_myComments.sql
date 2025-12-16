CREATE OR ALTER FUNCTION udf_myComments (@Username VARCHAR(30))
RETURNS TABLE AS RETURN ( SELECT * FROM v_Tea WHERE Autor = @Username );
GO

CREATE OR ALTER FUNCTION udf_commentsLiked (@Username VARCHAR(30))
RETURNS TABLE AS RETURN (
    SELECT C.texto, C.username AS Autor, V.nomeConteudo, V.nomeMarca, L.data_like
    FROM LikesComentario L
    INNER JOIN Comentario C ON L.idComentario = C.idComentario
    INNER JOIN v_Tea V ON C.idComentario = V.idComentario
    WHERE L.username = @Username
);