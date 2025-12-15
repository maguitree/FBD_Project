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
