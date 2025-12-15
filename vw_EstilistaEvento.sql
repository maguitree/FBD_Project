
GO
CREATE VIEW EstilistaEvento AS
SELECT DISTINCT Evento.idEvento, descricao, Estilista.id, Estilista.nome
FROM Evento JOIN Colecao ON Evento.idEvento = Colecao.idEvento AND Evento.idMarca = Colecao.idMarca
	JOIN EstilistaCriaColecao ON Colecao.id = EstilistaCriaColecao.idColecao
	JOIN Estilista ON Estilista.id = EstilistaCriaColecao.idEstilista
GO