CREATE OR ALTER PROCEDURE sp_criarLook
    @Descricao VARCHAR(100),
    @IdColecao INT,
    @IdModelo INT 
AS
BEGIN
    SET NOCOUNT ON;
    
    BEGIN TRANSACTION;
    BEGIN TRY
        INSERT INTO Conteudo DEFAULT VALUES;
        
        DECLARE @NewID INT = SCOPE_IDENTITY();

        INSERT INTO Look (idLook, descricao, idColecao, idModelo)
        VALUES (@NewID, @Descricao, @IdColecao, @IdModelo);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW; 
    END CATCH
END