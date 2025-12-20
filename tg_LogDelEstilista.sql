CREATE OR ALTER TRIGGER trg_LogDelEstilista ON Estilista 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Estilista', id, SYSTEM_USER FROM deleted;
END;