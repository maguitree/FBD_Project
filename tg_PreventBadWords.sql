CREATE OR ALTER TRIGGER tg_PreventBadWords
ON Comentario
INSTEAD OF INSERT
AS
BEGIN
    BEGIN TRY


        DECLARE @BadComments TABLE(
            id INT,
            texto NVARCHAR(500)
        );

        INSERT INTO @BadComments (id, texto)
        SELECT i.idComentario, i.texto
        FROM inserted i
        JOIN BadWords b
            ON i.texto LIKE '%' + b.badword + '%';

        -- Delete or reject bad comments
        IF EXISTS (SELECT 1 FROM @BadComments)
			BEGIN
				DELETE FROM Conteudo
				WHERE Conteudo.id IN (SELECT id FROM @BadComments);

			THROW 80085, 'Comment Blocked! Bad Word Used!', 1;

			END

        -- Insert only good comments
        INSERT INTO Comentario (idComentario, texto, username)
        SELECT i.idComentario, i.texto, i.username
        FROM inserted i
        LEFT JOIN @BadComments bc ON i.idComentario = bc.id
        WHERE bc.id IS NULL;

		END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END
