GO
CREATE VIEW ModeloEvento AS
SELECT Evento.idEvento, Evento.idMarca, Evento.descricao, Modelo.id, Modelo.nome
FROM Modelo JOIN LOOK ON Look.idModelo=Modelo.id 
	JOIN Colecao ON idColecao=Colecao.id 
	JOIN Evento ON Colecao.idEvento = Evento.idEvento AND Colecao.idMarca = Evento.idMarca
GO