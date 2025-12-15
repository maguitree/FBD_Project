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
