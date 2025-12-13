GO
CREATE VIEW ColecaoEvento AS
SELECT Evento.idEvento, descricao, Colecao.id, Colecao.nome
FROM Evento JOIN Colecao ON Evento.idEvento = Colecao.idEvento AND Evento.idMarca = Colecao.idMarca
GO