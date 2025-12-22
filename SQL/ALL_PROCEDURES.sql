CREATE OR ALTER PROCEDURE sp_login
	@username VARCHAR(30),
	@password VARCHAR(30)
AS
BEGIN
	IF EXISTS (SELECT 1 FROM Utilizador WHERE username = @username AND password = @password)
	BEGIN
		SELECT is_admin FROM Utilizador WHERE username = @username;
	END
	ELSE
	BEGIN
		RETURN -1
	END
END
GO


CREATE OR ALTER PROCEDURE sp_criarMarca
	@Nome VARCHAR(30),
	@Sede VARCHAR(30),
	@DataCriacao DATE
AS
BEGIN
	BEGIN TRANSACTION
	BEGIN TRY
		INSERT INTO Seguivel DEFAULT VALUES;
		DECLARE @NewID INT = SCOPE_IDENTITY();

		INSERT INTO Marca (id, nome, sede, data_criacao)
		VALUES (@NewID, @Nome, @Sede, @DataCriacao);

		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
		ROLLBACK TRANsACTION; THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE sp_criarModelo
	@Nome VARCHAR(50),
    @Tipo VARCHAR(30),
    @Idade INT,
    @Origem VARCHAR(30)
AS
BEGIN
	BEGIN TRANSACTION
	BEGIN TRY
		INSERT INTO Seguivel DEFAULT VALUES;
		DECLARE @NewID INT = SCOPE_IDENTITY();

		INSERT INTO Modelo (id, nome, tipo, idade, origem)
		VALUES(@NewID, @Nome, @Tipo, @Idade, @Origem);

		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
		ROLLBACK TRANSACTION; THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE  sp_criarEstilista
	@Nome VARCHAR(30),
	@IdMarca INT
AS 
BEGIN
	BEGIN TRANSACTION
	BEGIN TRY
		INSERT INTO Seguivel DEFAULT VALUES;
        DECLARE @NewID INT = SCOPE_IDENTITY();

        INSERT INTO Estilista (id, nome, idMarca)
        VALUES (@NewID, @Nome, @IdMarca);

		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
		ROLLBACK TRANSACTION; THROW;
	END CATCH
END
GO

CREATE OR ALTER PROCEDURE sp_criarEvento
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
GO


GO
CREATE OR ALTER PROCEDURE sp_criarColecao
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
GO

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
GO

CREATE OR ALTER PROCEDURE sp_AddComment
	@Username VARCHAR(30),
	@Texto VARCHAR(500)
AS
BEGIN
	BEGIN TRANSACTION
	BEGIN TRY
		INSERT INTO Conteudo DEFAULT VALUES;
		DECLARE @NewID INT = SCOPE_IDENTITY();

		INSERT INTO Comentario (idComentario, texto, username)
		VALUES (@NewID, @Texto , @Username);

		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
		ROLLBACK TRANsACTION; THROW;
	END CATCH
END
GO


GO
CREATE OR ALTER PROCEDURE sp_eliminarMarca
    @Id INT
AS
BEGIN
    DELETE FROM Seguivel WHERE id = @Id;
END
GO

CREATE OR ALTER PROCEDURE sp_eliminarModelo
    @Id INT
AS
BEGIN
    DELETE FROM Seguivel WHERE id = @Id;
END
GO

CREATE OR ALTER PROCEDURE sp_eliminarEstilista
	@Id INT
AS
BEGIN
	DELETE FROM Seguivel WHERE id = @Id;
END
GO

CREATE OR ALTER PROCEDURE sp_eliminarEvento
    @IdEvento INT,
    @IdMarca INT
AS
BEGIN
    DELETE FROM Evento WHERE idEvento = @IdEvento AND idMarca = @IdMarca;
END
GO

CREATE OR ALTER PROCEDURE sp_eliminarColecao
    @Id INT
AS
BEGIN
    DELETE FROM Conteudo WHERE id = @Id;
END
GO

CREATE OR ALTER PROCEDURE sp_RemoveComment
	@Username VARCHAR(30),
	@idComentario INT
AS
BEGIN
	BEGIN TRANSACTION
	BEGIN TRY
		DELETE FROM Comentario WHERE idComentario = @idComentario;
		DELETE FROM GostaDe Where id = @idComentario;
		DELETE FROM Conteudo WHERE id = @idComentario;
		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
		ROLLBACK TRANsACTION; THROW;
	END CATCH
END
GO


GO
CREATE OR ALTER PROCEDURE sp_FollowMarca
    @Username NVARCHAR(30),
    @MarcaId INT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM Segue WHERE Segue.username = @Username AND Segue.id = @MarcaId)
    BEGIN
		DELETE FROM Segue WHERE Segue.username = @Username AND Segue.id = @MarcaId;
    END
    ELSE
    BEGIN
        INSERT INTO Segue (username, id) VALUES (@Username, @MarcaId);
        RETURN 1;
    END
END
GO

CREATE OR ALTER PROCEDURE sp_FollowModel
    @Username NVARCHAR(30),
    @ModelId INT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM Segue WHERE Segue.username = @Username AND Segue.id = @ModelId)
    BEGIN
		DELETE FROM Segue WHERE Segue.username = @Username AND Segue.id = @ModelId;
        RETURN 0;
    END
    ELSE
    BEGIN
        INSERT INTO Segue (username, id) VALUES (@Username, @ModelId);
        RETURN 1;
    END
END
GO

CREATE OR ALTER PROCEDURE sp_FollowStylist
    @Username NVARCHAR(30),
    @StylistId INT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM Segue WHERE Segue.username = @Username AND Segue.id = @StylistId)
    BEGIN
		DELETE FROM Segue WHERE Segue.username = @Username AND Segue.id = @StylistId;
        RETURN 0;
    END
    ELSE
    BEGIN
        INSERT INTO Segue (username, id) VALUES (@Username, @StylistId);
        RETURN 1;
    END
END
GO


GO
CREATE OR ALTER PROCEDURE sp_LikeCollection
	@Username NVARCHAR(30),
	@CollectionId INT
AS
BEGIN
	SET NOCOUNT ON;
	IF EXISTS(SELECT 1 FROM GostaDe WHERE GostaDe.username = @Username AND GostaDe.id = @CollectionId)
	BEGIN
		DELETE FROM GostaDe WHERE GostaDe.username = @Username AND GostaDe.id = @CollectionId;
		RETURN 0;
	END
	ELSE
	BEGIN
		INSERT INTO GostaDe (GostaDe.username, GostaDe.id) VALUES (@Username, @CollectionId);
		RETURN 1;
	END
END
GO

CREATE OR ALTER PROCEDURE sp_LikeLook 
	@Username NVARCHAR(30),
	@LookId INT
AS
BEGIN
	SET NOCOUNT ON;
	IF EXISTS(SELECT 1 FROM GostaDe WHERE GostaDe.username = @Username AND GostaDe.id = @LookId)
	BEGIN
		DELETE FROM GostaDe WHERE GostaDe.username = @Username AND GostaDe.id = @LookId;
		RETURN 0;
	END
	ELSE
	BEGIN
		INSERT INTO GostaDe (GostaDe.username, GostaDe.id) VALUES (@Username, @LookId);
		RETURN 1;
	END
END
GO

CREATE OR ALTER PROCEDURE sp_DarLikeComentario
    @IdComentario INT,
    @Username VARCHAR(30)
AS
BEGIN
    IF EXISTS (SELECT 1 FROM GostaDe WHERE username = @Username AND id = @IdComentario)
    BEGIN
        DELETE FROM GostaDe WHERE username = @Username AND id = @IdComentario;
    END
    ELSE
    BEGIN
        INSERT INTO GostaDe (username, id) VALUES (@Username, @IdComentario);
    END
END
GO