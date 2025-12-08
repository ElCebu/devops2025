CREATE FUNCTION [dbo].[BuscarNivelRotacion]
(
	-- Add the parameters for the function here
	@CodProducto varchar(50)
)
RETURNS int
AS
BEGIN
	DECLARE @resultado int

	SELECT @resultado = Rotacion FROM BazarAvenida.dbo.Mercade WHERE codigo = @CodProducto

	
	RETURN COALESCE(@resultado,0)

END

GO

