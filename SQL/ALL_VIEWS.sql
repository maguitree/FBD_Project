CREATE OR ALTER VIEW MarcaFollowers AS
SELECT Marca.id,
       f.Followers AS Followers
FROM Marca
LEFT JOIN (
    SELECT Seguivel.id, COUNT(username) AS Followers
    FROM Seguivel
    LEFT JOIN Segue ON Seguivel.id = Segue.id
    GROUP BY Seguivel.id
) f ON Marca.id = f.id;
GO

CREATE OR ALTER VIEW ModelFollowers AS
SELECT Modelo.id,
       f.Followers AS Followers
FROM Modelo
LEFT JOIN (
    SELECT Seguivel.id, COUNT(username) AS Followers
    FROM Seguivel
    LEFT JOIN Segue ON Seguivel.id = Segue.id
    GROUP BY Seguivel.id
) f ON Modelo.id = f.id;
GO

CREATE OR ALTER VIEW StylistFollowers AS
SELECT Estilista.id,
       f.Followers AS Followers
FROM Estilista
LEFT JOIN (
    SELECT Seguivel.id, COUNT(username) AS Followers
    FROM Seguivel
    LEFT JOIN Segue ON Seguivel.id = Segue.id
    GROUP BY Seguivel.id
) f ON Estilista.id = f.id;
GO

CREATE OR ALTER VIEW CollectionLikes AS
SELECT Colecao.id,
       f.Likes AS Likes
FROM Colecao
LEFT JOIN (
    SELECT Conteudo.id, COUNT(username) AS Likes
    FROM Conteudo
    LEFT JOIN GostaDe ON Conteudo.id = GostaDe.id
    GROUP BY Conteudo.id
) f ON Colecao.id = f.id;
GO

CREATE OR ALTER VIEW LookLikes AS
SELECT Look.idLook AS idLook,
       f.Likes AS Likes
FROM Look
LEFT JOIN (
    SELECT Conteudo.id, COUNT(username) AS Likes
    FROM Conteudo
    LEFT JOIN GostaDe ON Conteudo.id = GostaDe.id
    GROUP BY Conteudo.id
) f ON Look.idLook = f.id;
GO

CREATE OR ALTER VIEW vw_CommentLikes AS
SELECT 
    C.idComentario,
    C.username AS Autor,
    C.texto AS Comentario,
    C.data_hora AS Hora,
	ISNULL(COUNT(GostaDe.username),0) AS Likes

FROM Comentario C
	JOIN Conteudo ON C.idComentario = Conteudo.id
	LEFT JOIN GostaDe ON Conteudo.id = GostaDe.id
GROUP BY C.idComentario, C.username, C.texto, C.data_hora
GO

CREATE OR ALTER VIEW AllBrandInfo AS
SELECT Marca.id, Marca.nome, Seguivel.followers, Evento.descricao AS Evento, Colecao.nome AS Coleção, Modelo.nome AS Modelo, Estilista.nome AS Estilista
FROM Marca
	JOIN Evento ON Marca.id = Evento.idMarca
	JOIN Estilista ON Estilista.idMarca = Marca.id
	JOIN Colecao ON Colecao.idEvento = Evento.idEvento AND Colecao.idMarca = Evento.idMarca
	JOIN Look ON Look.idColecao = Colecao.id
	JOIN Modelo ON Look.idModelo = Modelo.id
	Join Seguivel ON Seguivel.id = Marca.id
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

CREATE VIEW AllEventInfo AS 
SELECT Evento.idEvento, Evento.descricao, Modelo.nome AS Modelo, Colecao.nome AS Coleção, Look.descricao AS Look, Roupa.nome AS Roupa, Estilista.nome AS Estilista
FROM Evento JOIN Colecao ON Colecao.idEvento = Evento.idEvento AND Colecao.idMarca = Evento.idMarca
	JOIN Look ON Look.idColecao = Colecao.id
	JOIN Roupa ON Roupa.idLook = Look.idLook
	JOIN EstilistaCriaColecao ON EstilistaCriaColecao.idColecao = Colecao.id
	JOIN Estilista ON Estilista.id = EstilistaCriaColecao.idEstilista
	JOIN Modelo ON Look.idModelo = Modelo.id
GO

CREATE OR ALTER VIEW AllCollectionInfo AS
SELECT
	Colecao.id,
	Colecao.nome,
	CollectionLikes.Likes AS CollectionLikes,
	Estilista.nome AS Estilista,
	Estilista.id AS idEstilista,
	StylistFollowers.Followers AS EstilistaFollowers,
	Modelo.nome AS Modelo,
	Look.descricao AS Look,
	Look.idLook AS idLook,
	LookLikes.Likes AS LookLikes,
	Roupa.nome AS Roupa
FROM Colecao
	JOIN Look ON Colecao.id = Look.idColecao
	JOIN Roupa ON Look.idLook = Roupa.idLook
	JOIN EstilistaCriaColecao ON EstilistaCriaColecao.idColecao = Colecao.id
	JOIN Estilista ON Estilista.id = EstilistaCriaColecao.idEstilista
	JOIN Modelo ON Look.idModelo = Modelo.id
	JOIN CollectionLikes ON Colecao.id = CollectionLikes.id
	JOIN StylistFollowers ON Estilista.id = StylistFollowers.id
	JOIN LookLikes on LookLikes.idLook = Look.idLook