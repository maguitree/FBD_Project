CREATE OR ALTER FUNCTION udf_myComments (@Username VARCHAR(30))
RETURNS TABLE AS RETURN ( SELECT * FROM vw_CommentLikes WHERE Autor = @Username );
GO
