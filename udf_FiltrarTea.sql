CREATE OR ALTER FUNCTION udf_FiltrarTea (@UserBusca VARCHAR(50), @ConteudoBusca VARCHAR(100))
RETURNS TABLE
AS
RETURN (
    SELECT TOP 100 PERCENT 
        idComentario, Autor, Comentario, Likes, Hora, nomeConteudo, nomeMarca
    FROM v_Tea
    WHERE 
        (@UserBusca IS NULL OR Autor LIKE '%' + @UserBusca + '%') 
        AND 
        (@ConteudoBusca IS NULL OR nomeConteudo LIKE '%' + @ConteudoBusca + '%')
    ORDER BY Hora DESC
);