
CREATE OR ALTER VIEW vw_CommentLikes AS
SELECT 
    C.idComentario,
    C.username AS Autor,
    C.texto AS Comentario,
    C.data_hora AS Hora,
	ISNULL(COUNT(GostaDe.username),0) AS Likes

FROM Comentario C
	JOIN Conteudo ON C.idComentario = Conteudo.id
	LEFT JOIN GostaDe ON Conteudo.id = GostaDe.id
GROUP BY C.idComentario, C.username, C.texto, C.data_hora