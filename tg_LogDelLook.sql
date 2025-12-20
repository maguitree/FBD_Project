CREATE OR ALTER TRIGGER trg_LogDelLook ON Look 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Look', idLook, SYSTEM_USER FROM deleted;
END;