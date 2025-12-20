CREATE OR ALTER FUNCTION udf_commentsLiked (@Username VARCHAR(30))
RETURNS TABLE
AS
RETURN (
    SELECT 
		C.idComentario,
        C.texto AS Comentario,
        C.username AS Autor_Original,
		vw_CommentLikes.Likes AS Likes

    FROM Comentario C
		JOIN Conteudo ON C.idComentario = Conteudo.id
		JOIN GostaDe ON Conteudo.id = GostaDe.id
		JOIN vw_CommentLikes ON C.idComentario = vw_CommentLikes.idComentario
	WHERE GostaDe.username = @Username
);