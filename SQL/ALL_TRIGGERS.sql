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

        
        IF EXISTS (SELECT 1 FROM @BadComments)
			BEGIN
				DELETE FROM Conteudo
				WHERE Conteudo.id IN (SELECT id FROM @BadComments);

			THROW 80085, 'Comment Blocked! Bad Word Used!', 1;

			END

        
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
GO


GO
CREATE OR ALTER TRIGGER trg_LogDelMarca ON Marca 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Marca', id, SYSTEM_USER FROM deleted;
END;
GO


GO
CREATE OR ALTER TRIGGER trg_LogDelModelo ON Modelo 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Modelo', id, SYSTEM_USER FROM deleted;
END;
GO


GO
CREATE OR ALTER TRIGGER trg_LogDelEstilista ON Estilista 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Estilista', id, SYSTEM_USER FROM deleted;
END;
GO


GO
CREATE OR ALTER TRIGGER trg_LogDelColecao ON Colecao 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Colecao', id, SYSTEM_USER FROM deleted;
END;
GO


GO
CREATE OR ALTER TRIGGER trg_LogDelEvento ON Evento 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Evento', idEvento, SYSTEM_USER FROM deleted;
END;
GO


GO
CREATE OR ALTER TRIGGER trg_LogDelLook ON Look 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Look', idLook, SYSTEM_USER FROM deleted;
END;
GO