CREATE OR ALTER PROCEDURE sp_RemoveComment
	@Username VARCHAR(30),
	@idComentario INT
AS
BEGIN
	BEGIN TRANSACTION
	BEGIN TRY
		DELETE 
		FROM Comentario
		WHERE idComentario = @idComentario

		DELETE 
		FROM GostaDe
		Where id = @idComentario

		DELETE
		FROM Conteudo 
		WHERE id = @idComentario

		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
		ROLLBACK TRANsACTION; THROW;
	END CATCH
END
