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
