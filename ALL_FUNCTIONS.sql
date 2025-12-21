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
GO


GO
CREATE OR ALTER FUNCTION udf_FiltrarTea (@UserBusca VARCHAR(50), @ConteudoBusca VARCHAR(100))
RETURNS TABLE
AS
RETURN (
    SELECT TOP 100 PERCENT 
        idComentario, Autor, Comentario, Likes, Hora
    FROM vw_CommentLikes
    WHERE 
        (@UserBusca IS NULL OR Autor LIKE '%' + @UserBusca + '%') 
        AND 
        (@ConteudoBusca IS NULL OR Comentario LIKE '%' + @ConteudoBusca + '%')
    ORDER BY Hora DESC
);
GO


GO
CREATE OR ALTER FUNCTION udf_myComments (@Username VARCHAR(30))
RETURNS TABLE AS RETURN ( SELECT * FROM vw_CommentLikes WHERE Autor = @Username );
GO


GO
CREATE OR ALTER FUNCTION udf_getBrandScore(
	@idMarca INT
	)
RETURNS FLOAT
AS 
BEGIN
	
	DECLARE @score FLOAT;

	SELECT @score = 0 + MarcaFollowers.Followers * 15
					+ (SELECT ISNULL(SUM(StylistFollowers.Followers),0) * 10
						FROM Estilista
							JOIN StylistFollowers ON Estilista.id = StylistFollowers.id
						WHERE Estilista.idMarca = @idMarca)
					+ (SELECT ISNULL(SUM(CollectionLikes.Likes),0) * 5 + ISNULL(SUM(LookLikes.Likes),0) * 1 + ISNULL(SUM (ModelFollowers.Followers),0) * 10
						FROM Evento
							JOIN Colecao ON Evento.idEvento = Colecao.idEvento AND Evento.idMarca = Colecao.idMarca
							JOIN CollectionLikes ON Colecao.id = CollectionLikes.id
							JOIN Look ON Look.idColecao = Colecao.id
							JOIN LookLikes ON Look.idLook = LookLikes.idLook
							JOIN Modelo ON Look.idModelo = Modelo.id
							JOIN ModelFollowers ON Modelo.id = ModelFollowers.id
						WHERE Evento.idMarca = @idMarca)
	FROM Marca
		JOIN MarcaFollowers ON Marca.id = MarcaFollowers.id
	WHERE Marca.id = @idMarca

	RETURN @score	

END
GO


GO
CREATE OR ALTER FUNCTION udf_TopTrending (
	@tipo VARCHAR(20),
	@num	INT
	)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (@num) *
    FROM
    (
        
        SELECT
            Modelo.nome AS Who,
			ModelFollowers.Followers AS Score,
            'Modelo' AS tipo
        FROM ModelFollowers
			JOIN Modelo ON ModelFollowers.id = Modelo.id

        UNION ALL

        
        SELECT
			Look.descricao AS Who,
			LookLikes.Likes as Score,
            'Look' AS tipo
        FROM Look
			JOIN LookLikes ON Look.idLook = LookLikes.idLook

        UNION ALL

        
        SELECT
			Colecao.nome AS Who,
			CollectionLikes.Likes AS Score,
            'Colecao' AS tipo
        FROM Colecao
			JOIN CollectionLikes ON Colecao.id = CollectionLikes.id

        UNION ALL

        
        SELECT
			Marca.nome AS Who,
			dbo.udf_getBrandScore(Marca.id) AS Score,
            'Marca' AS tipo
        FROM Marca 

		UNION ALL

		
		 SELECT
			Estilista.nome AS Who,
			StylistFollowers.Followers AS Score,
            'Estilista' AS tipo
        FROM Estilista 
			JOIN StylistFollowers ON Estilista.id = StylistFollowers.id

    ) x
	WHERE tipo = @tipo
    ORDER BY Score DESC
);
GO

CREATE OR ALTER FUNCTION udf_TopTrending (
	@tipo VARCHAR(20),
	@num	INT
	)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (@num) *
    FROM
    (
        
        SELECT
            Modelo.nome AS Modelo,
			ModelFollowers.Followers AS Score,
            'Modelo' AS tipo
        FROM ModelFollowers
			JOIN Modelo ON ModelFollowers.id = Modelo.id

        UNION ALL

        
        SELECT
			Look.descricao AS Look,
			LookLikes.Likes as Score,
            'Look' AS tipo
        FROM Look
			JOIN LookLikes ON Look.idLook = LookLikes.Likes

        UNION ALL

        
        SELECT
			Colecao.nome AS Cole��o,
			CollectionLikes.Likes AS Score,
            'Colecao' AS tipo
        FROM Colecao
			JOIN CollectionLikes ON Colecao.id = CollectionLikes.id

        UNION ALL

        
        SELECT
			Marca.nome AS Marca,
			MarcaFollowers.Followers AS Score,
            'Marca' AS tipo
        FROM Marca 
			JOIN MarcaFollowers ON Marca.id = MarcaFollowers.id

		UNION ALL

		
		 SELECT
			Estilista.nome AS Estilista,
			StylistFollowers.Followers AS Score,
            'Estilista' AS tipo
        FROM Estilista 
			JOIN StylistFollowers ON Estilista.id = StylistFollowers.id

    ) x
	WHERE tipo = @tipo
    ORDER BY Score DESC
);
go