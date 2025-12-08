




-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[FormatosPorProductosActualizados]
	-- Add the parameters for the stored procedure here
	@IdSucursalUnico Int
	,@Formato int = null
	,@Nuevo bit = null
	,@Impreso bit = null
	,@FechaDesde date = null
	,@FechaHasta date = null
	,@Outlet bit = 0
	,@Stock bit = 0
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SET @Outlet = COALESCE(@Outlet, 0)
	
	SELECT Codigo, Producto, Precio, Estado, Fecha
	FROM
		(
			SELECT Codigo, Producto, Precio, Estado, Fecha, ROW_NUMBER() OVER (PARTITION BY Codigo ORDER BY Fecha DESC) RN
			FROM
				(
					SELECT DISTINCT
						E.Codigo
						,COALESCE(E.DescripcionEstandarizada, E.Descrip) AS Producto
						,REPLACE(CONVERT(VARCHAR, MegatoneWeb.dbo.UltimoPrecio(A.poferta, A.ppromocion, A.pventa)), '.', ',') AS Precio
						,(CASE WHEN A.nuevo=1 THEN 'ACTUALIZADO' ELSE  CONVERT(CHAR, A.Fecha, 103) END) AS Estado
						,A.Fecha
					FROM
						CartonesPrecios.dbo.Actualizaciones A
						JOIN BazarAvenida.dbo.Mercade E 
							ON A.CodProducto = E.Codigo COLLATE SQL_Latin1_General_CP1_CI_AS
						LEFT OUTER JOIN CartonesPrecios.dbo.Familias F
							ON E.id_subfamilia=F.CodFamilia
					WHERE
						--f.IdFormato=@formato and
						(
							@formato IS NULL
							OR (@Formato IS NOT NULL AND F.IdFormato = @Formato)
						)
						AND 
						A.IdSucursalUnico=@IdSucursalUnico
						AND NOT (E.id_marca = 286 AND A.PPromocion = 0 AND A.POferta = 0)
						AND (
								(
									(
										CASE
											WHEN @FechaDesde IS NULL AND @FechaHasta IS NULL 
												AND CONVERT(CHAR, a.fecha, 103) = CONVERT(CHAR, GETDATE(), 103) --- SOLO HOY!!!!
													then 1
											WHEN @FechaDesde IS NOT NULL AND @FechaHasta IS NOT NULL 
												AND CAST(a.fecha AS DATE) BETWEEN @FechaDesde AND @FechaHasta
													THEN 1
											ELSE 0
										END
									)=1
									AND COALESCE(@Stock, 0)=0
									AND (@Nuevo IS NULL OR A.Nuevo=@Nuevo)
									AND (@Impreso IS NULL OR A.Impreso = @Impreso)
									AND A.EsOutlet = @Outlet
								)
							OR COALESCE(@Stock,0)=1
						)
				) A
		) t
	WHERE
	(	COALESCE(@Stock,0)=0
		OR (COALESCE(@Stock,0)=1 AND RN=1)) 
END

GO

