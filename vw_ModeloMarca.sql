
GO
CREATE VIEW ModeloMarca AS
SELECT DISTINCT
    Modelo.id,
    Modelo.nome,         
    Marca.nome AS Marca
FROM Modelo
JOIN Look ON Modelo.id = Look.idModelo
JOIN Roupa ON Look.idLook = Roupa.idLook
JOIN Colecao ON Colecao.id = Look.idColecao
JOIN Evento ON Evento.idEvento = Colecao.idEvento
           AND Evento.idMarca = Colecao.idMarca
JOIN Marca ON Evento.idMarca = Marca.id
GO