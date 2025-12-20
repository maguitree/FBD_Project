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
