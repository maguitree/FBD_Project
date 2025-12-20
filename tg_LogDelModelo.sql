CREATE OR ALTER TRIGGER trg_LogDelModelo ON Modelo 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Modelo', id, SYSTEM_USER FROM deleted;
END;