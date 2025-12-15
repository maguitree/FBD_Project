
GO
CREATE VIEW ModeloLook AS
SELECT 
    Modelo.id,
    Modelo.nome,         
    Look.descricao AS Look
FROM Modelo
JOIN Look ON Modelo.id = Look.idModelo
GO