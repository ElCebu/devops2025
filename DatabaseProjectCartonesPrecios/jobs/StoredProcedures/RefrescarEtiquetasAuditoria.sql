
























-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
------ =============================================
CREATE PROCEDURE [jobs].[RefrescarEtiquetasAuditoria]
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	--SET NOCOUNT ON;

     --Insert statements for procedure here
	-- tabla con la data actualizada.
	DROP TABLE IF EXISTS #CantidadMuestra
	SELECT distinct 
		S.Codigo as CodProducto,
		vta.IdSucursalUnico,
		S.cantidad		
	INTO #CantidadMuestra  -- select *
	FROM 
		BazarAvenida.dbo.Stocksuc S with(nolock)
		join BazarAvenida.dbo.SucursalesDepositosIdSucursalUnico as Vta
			on  S.sucursal=Vta.CodigoSucursal 
				and left(S.lugar,2)='DE' 
				and coalesce(try_cast(right(replace(rtrim(s.lugar),'P','0'),2) as int),-1) in (Vta.vta_aso) --- muestra 
		WHERE 
		S.cantidad > 0
		and s.codigo not like '%INS'
		and try_cast(right(replace(rtrim(s.lugar),'P','0'),2) as int)!=vta.out_aso --Saco los Outlet

	

	--select * from #CantidadMuestra where CodProducto='TEL3230ssg' and IdSucursalUnico=5
	------------------------------------------------------------------------------------------------------
	--INserto la relacion articulo sucursal y Outlet si no estan
	MERGE INTO Actualizaciones.Articulos AS target USING #CantidadMuestra AS source
		ON target.codproducto = source.CodProducto
			AND target.IdSucursalUnico = source.IdSucursalUnico
			AND target.EsOutlet = 0 -- Si deseas verificar también este campo
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (codproducto, IdSucursalUnico, EsOutlet)
			VALUES (source.CodProducto, source.IdSucursalUnico, 0)
	;

MERGE [Actualizaciones].[EtiquetasAuditoria] AS TARGET
USING (
    SELECT
        a.Id AS IdArticulos,
        cm.cantidad
    FROM #CantidadMuestra cm
    INNER JOIN Actualizaciones.Articulos a  
        ON cm.codproducto = a.CodProducto
        AND cm.IdSucursalUnico = a.IdSucursalUnico
        AND a.EsOutlet = 0
) AS SOURCE
ON TARGET.IdArticulos = SOURCE.IdArticulos

WHEN MATCHED AND SOURCE.cantidad > TARGET.Cantidad THEN
    UPDATE SET TARGET.Cantidad = SOURCE.cantidad,
				TARGET.Impreso=0,
				target.fechaModificacion=getdate()
WHEN NOT MATCHED BY TARGET THEN
    INSERT (IdArticulos, Cantidad)
    VALUES (SOURCE.IdArticulos, SOURCE.cantidad)
WHEN NOT MATCHED BY SOURCE THEN
    DELETE;


END

GO

