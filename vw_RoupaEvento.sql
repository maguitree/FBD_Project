GO
CREATE VIEW RoupaEvento AS 
SELECT Evento.idEvento, Evento.descricao, Roupa.idRoupa, Roupa.nome, Roupa.cor
FROM Evento JOIN Colecao ON Colecao.idEvento = Evento.idEvento AND Colecao.idMarca = Evento.idMarca
	JOIN Look ON Look.idColecao = Colecao.id
	JOIN Roupa ON Roupa.idLook = Look.idLook
GO