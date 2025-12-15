GO
CREATE VIEW LookEvento AS 
SELECT Evento.idEvento, Evento.descricao, Look.idLook, Look.descricao AS look
FROM Evento JOIN Colecao ON Colecao.idEvento = Evento.idEvento AND Colecao.idMarca = Evento.idMarca
	JOIN Look ON Look.idColecao = Colecao.id
GO