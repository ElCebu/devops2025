CREATE FUNCTION [dbo].[PrecioOutlet]
(	
	@Tipo char(1), --Tipo A,B,C,D ya viene dado como parametro desde la consulta SQL (lo averigua desde ahi antes)
	@PrecioPromo decimal(10,2),
	@PrecioLista decimal(10,2),
	@TipoPrecio varchar(50) --Dos valores posibles, 'contado' o 'cuotas', depende lo que elija el usuario para imprimir
)
RETURNS decimal(10,2)
AS
BEGIN
	-- Declare the return variable here
	DECLARE @mincontado decimal(10,2)
	DECLARE @minfinanciado decimal (10,2)
	DECLARE @resultado decimal(10,2)	
	DECLARE @precioFinal decimal(10,2)

	SET @precioFinal = @PrecioLista

	IF @PrecioPromo > 0
		SET @precioFinal = @PrecioPromo	

	-- Buscamos primero en la tabla Precios_EsOutlet los valores que le corresponden por ser del tipo de outlet
	SELECT @mincontado = MIN_CTDO,@minfinanciado = MIN_CRED FROM BazarAvenida.dbo.EsOutlet WHERE codigo = @Tipo
	
	-- Aplicamos la formula dependiendo el tipo de precio que busca, usa el mismo criterio que procprec
	IF @TipoPrecio = 'contado' 
		SET @resultado = @precioFinal * (1 - @mincontado / 100)	
	
	IF @TipoPrecio = 'cuotas'
		SET @resultado = @precioFinal * (1 - @minfinanciado / 100)
		
	-- Return the result of the function
	IF @resultado is null
		BEGIN
			SET @resultado = 0
		END
	RETURN @resultado

END

GO

