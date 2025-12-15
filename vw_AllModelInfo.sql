GO
CREATE OR ALTER VIEW AllModelInfo AS
SELECT 
    Modelo.id,
    Modelo.nome,  
	ModelFollowers.Followers AS Followers,
    Marca.nome AS Marca,
    Evento.descricao AS Evento,
    Colecao.nome AS Coleção,        
    Look.descricao AS Look,
    Roupa.nome AS Roupa,
    Estilista.nome AS Estilista
FROM Modelo
JOIN Look ON Modelo.id = Look.idModelo
JOIN Roupa ON Look.idLook = Roupa.idLook
JOIN Colecao ON Colecao.id = Look.idColecao
JOIN Evento ON Evento.idEvento = Colecao.idEvento
           AND Evento.idMarca = Colecao.idMarca
JOIN Marca ON Evento.idMarca = Marca.id
JOIN EstilistaCriaColecao ON EstilistaCriaColecao.idColecao = Colecao.id
JOIN Estilista ON Estilista.id = EstilistaCriaColecao.idEstilista
JOIN ModelFollowers ON Modelo.id = ModelFollowers.id
GO