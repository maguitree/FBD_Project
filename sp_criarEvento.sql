CREATE PROCEDURE sp_criarEvento
	@IdMarca INT,
    @Ano INT,
    @Epoca VARCHAR(30),
    @Local VARCHAR(50),
    @Descricao VARCHAR(400)
AS
BEGIN
    BEGIN TRANSACTION
	BEGIN TRY
		DECLARE @ProxID INT;
		SELECT @ProxID = ISNULL(MAX(idEvento), 0) + 1
		FROM Evento
		WHERE idMarca = @IdMarca;

		INSERT INTO Evento(idEvento, idMarca, ano, epoca, local, descricao)
		VALUES(@ProxID, @IdMarca, @Ano, @Epoca, @Local, @Descricao);

        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION; THROW;
    END CATCH
END