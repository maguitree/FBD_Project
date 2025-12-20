CREATE OR ALTER TRIGGER trg_LogDelMarca ON Marca 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Marca', id, SYSTEM_USER FROM deleted;
END;