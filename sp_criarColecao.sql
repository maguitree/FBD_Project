CREATE PROCEDURE sp_criarColecao
    @NomeColecao VARCHAR(30),
    @IdEvento INT,
    @IdMarca INT
AS
BEGIN
    BEGIN TRANSACTION
    BEGIN TRY
        INSERT INTO Conteudo DEFAULT VALUES;
        DECLARE @NewID INT = SCOPE_IDENTITY();

        INSERT INTO Colecao (id, nome, idEvento, idMarca)
        VALUES (@NewID, @NomeColecao, @IdEvento, @IdMarca);

        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION; THROW;
    END CATCH
END