CREATE OR ALTER VIEW AllCollectionInfo AS
SELECT
	Colecao.id,
	Colecao.nome,
	CollectionLikes.Likes AS CollectionLikes,
	Estilista.nome AS Estilista,
	Estilista.id AS idEstilista,
	StylistFollowers.Followers AS EstilistaFollowers,
	Modelo.nome AS Modelo,
	Look.descricao AS Look,
	Look.idLook AS idLook,
	LookLikes.Likes AS LookLikes,
	Roupa.nome AS Roupa
FROM Colecao
	JOIN Look ON Colecao.id = Look.idColecao
	JOIN Roupa ON Look.idLook = Roupa.idLook
	JOIN EstilistaCriaColecao ON EstilistaCriaColecao.idColecao = Colecao.id
	JOIN Estilista ON Estilista.id = EstilistaCriaColecao.idEstilista
	JOIN Modelo ON Look.idModelo = Modelo.id
	JOIN CollectionLikes ON Colecao.id = CollectionLikes.id
	JOIN StylistFollowers ON Estilista.id = StylistFollowers.id
	JOIN LookLikes on LookLikes.idLook = Look.idLook