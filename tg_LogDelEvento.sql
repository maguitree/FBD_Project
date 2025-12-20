CREATE OR ALTER TRIGGER trg_LogDelEvento ON Evento 
AFTER DELETE AS
BEGIN
    INSERT INTO LogRemocoes (tabela_afetada, id_removido, quem_removeu)
    SELECT 'Evento', idEvento, SYSTEM_USER FROM deleted;
END;