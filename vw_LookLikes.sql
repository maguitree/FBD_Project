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
