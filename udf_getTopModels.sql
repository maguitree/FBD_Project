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
        -- MODELOS
        SELECT
            Modelo.nome AS Modelo,
			ModelFollowers.Followers AS Score,
            'Modelo' AS tipo
        FROM ModelFollowers
			JOIN Modelo ON ModelFollowers.id = Modelo.id

        UNION ALL

        -- LOOKS
        SELECT
			Look.descricao AS Look,
			LookLikes.Likes as Score,
            'Look' AS tipo
        FROM Look
			JOIN LookLikes ON Look.idLook = LookLikes.Likes

        UNION ALL

        -- COLEÇÕES
        SELECT
			Colecao.nome AS Coleção,
			CollectionLikes.Likes AS Score,
            'Colecao' AS tipo
        FROM Colecao
			JOIN CollectionLikes ON Colecao.id = CollectionLikes.id

        UNION ALL

        -- MARCAS
        SELECT
			Marca.nome AS Marca,
			MarcaFollowers.Followers AS Score,
            'Marca' AS tipo
        FROM Marca 
			JOIN MarcaFollowers ON Marca.id = MarcaFollowers.id

		UNION ALL

		-- ESTILISTAS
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