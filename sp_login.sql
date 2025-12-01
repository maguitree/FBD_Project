CREATE PROCEDURE sp_login
	@username VARCHAR(30),
	@password VARCHAR(30)
AS
BEGIN
	IF EXISTS (SELECT 1 FROM Utilizador WHERE username = @username AND password = @password)
	BEGIN
		SELECT is_admin FROM Utilizador WHERE username = @username;
	END
	ELSE
	BEGIN
		RETURN -1
	END
END
