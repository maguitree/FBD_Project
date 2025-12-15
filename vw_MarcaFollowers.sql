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
