
GO
CREATE VIEW ModeloColecao AS
SELECT DISTINCT
    Modelo.id,
    Modelo.nome,         
    Colecao.nome AS Coleção       
FROM Modelo
JOIN Look ON Modelo.id = Look.idModelo
JOIN Roupa ON Look.idLook = Roupa.idLook
JOIN Colecao ON Colecao.id = Look.idColecao
GO