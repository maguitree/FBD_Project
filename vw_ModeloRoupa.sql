
GO
CREATE VIEW ModeloRoupa AS
SELECT 
    Modelo.id,
    Modelo.nome,         
    Roupa.nome AS Roupa
FROM Modelo
JOIN Look ON Modelo.id = Look.idModelo
JOIN Roupa ON Look.idLook = Roupa.idLook
GO