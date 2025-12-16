CREATE OR ALTER VIEW v_Tea AS
SELECT 
    C.idComentario,
    C.username AS Autor,
    C.texto AS Comentario,
    C.nLikes AS Likes,
    C.data_hora AS Hora,
    C.idConteudo,
    
    -- Tenta ir buscar o nome à tabela Colecao, se não der, tenta à tabela Look
    COALESCE(Col.nome, L.descricao, 'Desconhecido') AS nomeConteudo,
    COALESCE(M_Col.nome, 'Marca Desconhecida') AS nomeMarca

FROM Comentario C
LEFT JOIN Colecao Col ON C.idConteudo = Col.id
LEFT JOIN Marca M_Col ON Col.idMarca = M_Col.id
LEFT JOIN Look L ON C.idConteudo = L.idLook;