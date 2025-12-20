CREATE OR ALTER TRIGGER trg_LogDelColecao ON Colecao 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Colecao', id, SYSTEM_USER FROM deleted;
END;