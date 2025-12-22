-- para encontrar os nomes mais rapido
CREATE INDEX IX_Marca_Nome ON Marca(nome)
WITH (FILLFACTOR = 60);

CREATE INDEX IX_Modelo_Nome ON Modelo(nome)
WITH (FILLFACTOR = 60);

CREATE INDEX IX_Estilista_Nome ON Estilista(nome)
WITH (FILLFACTOR = 60);

CREATE INDEX IX_Colecao_Nome ON Colecao(nome)
WITH (FILLFACTOR = 60);

CREATE INDEX IX_Evento_Descricao ON Evento(descricao)
WITH (FILLFACTOR = 60);



-- no "ORDER BY data_hora DESC" para o feed carregar rápido
CREATE INDEX IX_Comentario_Data ON Comentario(data_hora);
-- sequencial insert, no fill factor needed

-- no filtro "WHERE Autor = @User"
CREATE INDEX IX_Comentario_User ON Comentario(username)
WITH (FILLFACTOR = 60);

-- para a ligação de Eventos e Marcas
CREATE INDEX IX_Evento_IdMarca ON Evento(idMarca);

-- para a ligação de Coleções
CREATE INDEX IX_Colecao_IdMarca ON Colecao(idMarca);
CREATE INDEX IX_Colecao_IdEvento ON Colecao(idEvento);

-- para a ligação Looks (Modelos e Coleções)
CREATE INDEX IX_Look_IdColecao ON Look(idColecao);
CREATE INDEX IX_Look_IdModelo ON Look(idModelo);

-- para a ligação de Estilistas
CREATE INDEX IX_Estilista_IdMarca ON Estilista(idMarca);

-- para a ligação de comentario
CREATE INDEX IX_GostaDe_IdConteudo ON GostaDe(id);


