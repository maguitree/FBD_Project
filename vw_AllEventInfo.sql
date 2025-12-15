
GO
CREATE VIEW AllEventInfo AS 
SELECT Evento.idEvento, Evento.descricao, Modelo.nome AS Modelo, Colecao.nome AS Coleção, Look.descricao AS Look, Roupa.nome AS Roupa, Estilista.nome AS Estilista
FROM Evento JOIN Colecao ON Colecao.idEvento = Evento.idEvento AND Colecao.idMarca = Evento.idMarca
	JOIN Look ON Look.idColecao = Colecao.id
	JOIN Roupa ON Roupa.idLook = Look.idLook
	JOIN EstilistaCriaColecao ON EstilistaCriaColecao.idColecao = Colecao.id
	JOIN Estilista ON Estilista.id = EstilistaCriaColecao.idEstilista
	JOIN Modelo ON Look.idModelo = Modelo.id
GO