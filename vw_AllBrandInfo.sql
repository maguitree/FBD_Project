CREATE OR ALTER VIEW AllBrandInfo AS
SELECT Marca.id, Marca.nome, Seguivel.followers, Evento.descricao AS Evento, Colecao.nome AS Coleção, Modelo.nome AS Modelo, Estilista.nome AS Estilista
FROM Marca
	JOIN Evento ON Marca.id = Evento.idMarca
	JOIN Estilista ON Estilista.idMarca = Marca.id
	JOIN Colecao ON Colecao.idEvento = Evento.idEvento AND Colecao.idMarca = Evento.idMarca
	JOIN Look ON Look.idColecao = Colecao.id
	JOIN Modelo ON Look.idModelo = Modelo.id
	Join Seguivel ON Seguivel.id = Marca.id