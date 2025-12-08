-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date, ,>
-- Description:	<Description, ,>
-- =============================================
CREATE FUNCTION [dbo].[ObtenerMup]
(
	-- Add the parameters for the function here
	@PrecioPromocion decimal,
	@PrecioLista decimal,
	@PrecioCosto decimal
)
RETURNS varchar(1)
AS
BEGIN
	-- Declare the return variable here
	DECLARE @Diferencia decimal
	DECLARE @Porcentaje decimal
	DECLARE @PrecioFinancia decimal
	DECLARE @Resultado varchar(1)
	
	IF @PrecioPromocion > 0
		SET @PrecioFinancia = @PrecioPromocion
	ELSE
		SET @PrecioFinancia = @PrecioLista
	
	IF @PrecioCosto > 0 
		BEGIN
			SET @Diferencia = ((@PrecioFinancia / @PrecioCosto) - 1) * 100
			SET @Porcentaje = ROUND(@Diferencia, 2)
			IF @Porcentaje <= 40
				SET @Resultado = 'D'
			ELSE IF @Porcentaje <= 45
				SET @Resultado = 'C'
			ELSE If @Porcentaje <= 50
				SET @Resultado = 'B'
			ELSE
				SET @Resultado = 'A'			
		END		
	ELSE
		SET @Resultado = ''

	-- Return the result of the function
	RETURN @Resultado

END

GO

