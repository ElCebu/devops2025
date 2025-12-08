














-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-------- =============================================
CREATE PROCEDURE   [jobs].[RefrescarActualizacionesOutlet]
AS
BEGIN

     --Insert statements for procedure here
	-- tabla con la data actualizada.
	DROP TABLE IF EXISTS #preciosOutelet
	SELECT distinct 
		S.Codigo as CodProducto,
		1 as IdModalidadDePago,
		BazarAvenida.dbo.BuscaPrecio('precio',	S.Codigo,	 S.sucursal,	M.p_venta) as PVenta,
		BazarAvenida.dbo.BuscaPrecio('promo',	S.Codigo,	 S.sucursal,	0) as PPromocion,
		BazarAvenida.dbo.BuscaPrecio('oferta',	S.Codigo,	 S.sucursal,	0) as POferta,
		BazarAvenida.dbo.BuscaPrecio('SINIMP',	S.Codigo,	 S.sucursal,	0) as PSinImp,
		CartonesPrecios.dbo.PrecioOutlet(OU.est_outlet,BazarAvenida.dbo.BuscaPrecio('promo',	S.Codigo,	 S.sucursal,	0),
											BazarAvenida.dbo.BuscaPrecio('precio',	S.Codigo,	 S.sucursal,	M.p_venta), 'contado') As PrecioOutlet,
			
		M.Rotacion as Discontinuo,
		M.id_subfamilia as CodFamilia,
		vta.IdSucursalUnico,
		M.p_costo,
		1 Idplan, --contado
		S.cantidad,
		cast((case when try_cast(right(replace(rtrim(s.lugar),'P','0'),2) as int)=vta.out_aso then 1 else 0 end) as bit) as EsOutlet,
		OU.est_outlet CategoriaOutlet
	INTO #preciosOutelet   -- select *
	FROM 
		BazarAvenida.dbo.Stocksuc S with(nolock)
		INNER JOIN BazarAvenida.dbo.Mercade M   with(nolock)
			ON S.Codigo = M.codigo
		INNER JOIN BazarAvenida.dbo.MovesOut OU 
			ON m.Codigo = OU.Cod_Pro AND OU.Sucursal = s.sucursal-- and OU.dep_ori = s.lugar
		join BazarAvenida.dbo.SucursalesDepositosIdSucursalUnico as Vta
			on  S.sucursal=Vta.CodigoSucursal 
				and left(S.lugar,2)='DE' 
				and coalesce(try_cast(right(replace(rtrim(s.lugar),'P','0'),2) as int),-1) in (Vta.out_aso) --- muestra ,outlet

		WHERE 
		S.cantidad > 0 and ou.cerrado=0
		AND M.baja = 0 and s.codigo not like '%INS'


			------------------------------------------------------------------------------------------------------
	--INserto la relacion articulo sucursal y Outlet si no estan
	MERGE INTO Actualizaciones.Articulos AS target USING ( select distinct codproducto, IdSucursalUnico, EsOutlet from  #preciosOutelet ) AS source
		ON target.codproducto = source.CodProducto
			AND target.IdSucursalUnico = source.IdSucursalUnico
			AND target.EsOutlet = source.EsOutlet
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (codproducto, IdSucursalUnico, EsOutlet)
			VALUES (source.CodProducto, source.IdSucursalUnico, source.EsOutlet)
;


				MERGE INTO CartonesPrecios.actualizaciones.DetallesOutlet AS De
		USING (
						SELECT 
					a.id AS IdArticulos, 
					 p.IdModalidadDePago IdMedioDePago,
					p.pventa AS PrecioVenta,
					p.POferta , 
					p.PPromocion AS PrecioPromocional,
					PrecioOutlet,
					p.Idplan AS IdPlan,
					GETDATE() AS fechaAlta,
					p.cantidad,
					p.PSinImp, CategoriaOutlet
					FROM #preciosOutelet AS p
					INNER JOIN cartonesprecios.Actualizaciones.Articulos AS a 
						ON p.codProducto = a.codproducto 
							AND p.idsucursalunico = a.idsucursalunico 
							AND p.esOutlet = a.esoutlet


			) AS Fu
					ON De.IdArticulos = Fu.IdArticulos
					AND De.IdModalidadDePago = Fu.IdMedioDePago
					and de.CategoriaOutlet = Fu.CategoriaOutlet
				--	AND De.IdPlan = Fu.IdPlan 	

		WHEN MATCHED AND ( De.PrecioVenta != Fu.PrecioVenta or --verifico si son diferentes algunos de los campos para actualizar y setear que lo vuelvan a impirimir
							De.PrecioPromocional != Fu.PrecioPromocional or de.PrecioOutlet!=fu.PrecioOutlet )		
			THEN UPDATE SET 
					PrecioVenta = Fu.PrecioVenta,
					PrecioPromocional = Fu.PrecioPromocional,
					PrecioOferta=fu.POferta,
					fechaAlta = Fu.fechaAlta,
					impreso=0,
					fechaimpresion='',
					fechamodificacion=getdate(),
					borrado=0,
					cantidad=fu.cantidad,
					PrecioSinImp=fu.PSinImp,
					PrecioOutlet=fu.PrecioOutlet
					,CategoriaOutlet=fu.CategoriaOutlet
		WHEN NOT MATCHED BY SOURCE  and IdModalidadDePago=1 THEN
			  UPDATE SET de.borrado=1 -- Borra los registros en Destino que no existen en Fuente
			-- Insertar registros nuevos
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (IdArticulos, IdModalidadDePago, PrecioVenta, PrecioPromocional, IdPlan, fechaAlta,impreso,PrecioOferta,cantidad, interes,PrecioSinImp, PrecioOutlet,CategoriaOutlet)
				VALUES (Fu.IdArticulos, Fu.IdMedioDePago, Fu.PrecioVenta, Fu.PrecioPromocional, Fu.IdPlan, Fu.fechaAlta,0,fu.POferta,fu.cantidad,0,fu.PSinImp, fu.PrecioOutlet, fu.CategoriaOutlet)
	;





END

GO

