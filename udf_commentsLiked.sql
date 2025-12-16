CREATE OR ALTER FUNCTION udf_ComentariosQueGostei (@Username VARCHAR(30))
RETURNS TABLE
AS
RETURN (
    SELECT 
        C.texto AS Comentario,
        C.username AS Autor_Original,
        E.descricao AS Evento,
        M.nome AS Marca,
        L.data_like AS Dei_Like_Em
    FROM LikesComentario L
    INNER JOIN Comentario C ON L.idComentario = C.idComentario
    INNER JOIN Evento E ON C.idEvento = E.idEvento AND C.idMarca = E.idMarca
    INNER JOIN Marca M ON E.idMarca = M.id
    WHERE L.username = @Username
);