CREATE PROCEDURE sp_eliminarColecao
    @Id INT
AS
BEGIN
    DELETE FROM Conteudo WHERE id = @Id;
END