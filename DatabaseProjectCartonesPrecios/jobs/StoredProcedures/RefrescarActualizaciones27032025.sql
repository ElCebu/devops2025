























-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
------ =============================================
CREATE PROCEDURE [jobs].[RefrescarActualizaciones27032025]
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
--	SET NOCOUNT ON;

    -- Insert statements for procedure here
	---- tabla con la data actualizada.
	DROP TABLE IF EXISTS #precios
	SELECT distinct
		S.Codigo as CodProducto,
		1 as IdModalidadDePago,
		BazarAvenida.dbo.BuscaPrecio('precio',	S.Codigo,	 S.sucursal,	M.p_venta) as PVenta,
		BazarAvenida.dbo.BuscaPrecio('promo',	S.Codigo,	 S.sucursal,	0) as PPromocion,
		BazarAvenida.dbo.BuscaPrecio('oferta',	S.Codigo,	 S.sucursal,	0) as POferta,
		--M.Rotacion as Discontinuo,
		M.id_subfamilia as CodFamilia,
		vta.IdSucursalUnico,
		M.p_costo,
		1 Idplan, --contado
		S.cantidad,
		cast((case when try_cast(right(replace(rtrim(s.lugar),'P','0'),2) as int)=vta.out_aso then 1 else 0 end) as bit) as EsOutlet
	INTO #precios   -- select *
	FROM
		BazarAvenida.dbo.Stocksuc S with(nolock)
		INNER JOIN BazarAvenida.dbo.Mercade M   with(nolock)
			ON S.Codigo = M.codigo
		join BazarAvenida.dbo.SucursalesDepositosIdSucursalUnico as Vta
			on  S.sucursal=Vta.CodigoSucursal
				and left(S.lugar,2)='DE'
				and coalesce(try_cast(right(replace(rtrim(s.lugar),'P','0'),2) as int),-1) in (Vta.vta_aso, Vta.out_aso) --- muestra ,outlet
		WHERE
		S.cantidad > 0
		AND M.baja = 0
		and try_cast(right(replace(rtrim(s.lugar),'P','0'),2) as int)!=vta.out_aso --Saco los Outlet

	------------------------------------------------------------------------------------------------------
	--INserto la relacion articulo sucursal y Outlet si no estan
	MERGE INTO Actualizaciones.Articulos AS target USING #precios AS source
		ON target.codproducto = source.CodProducto
			AND target.IdSucursalUnico = source.IdSucursalUnico
			AND target.EsOutlet = source.EsOutlet -- Si deseas verificar también este campo
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (codproducto, IdSucursalUnico, EsOutlet)
			VALUES (source.CodProducto, source.IdSucursalUnico, source.EsOutlet)
	;


	insert into Actualizaciones.RelacionMedioDePagoPlanes(Idplan,IdMedioDePago)
	select distinct Idplan, IdModalidadDePago
	from #precios  --coloco des porque es la modalidad de pago para el plan 800 de la tabla ModalidadDePagos
	where
		not exists (select 1
					from #precios pr inner join  Actualizaciones.RelacionMedioDePagoPlanes rpp
						on pr.IdPlan=rpp.IdPlan and rpp.IdMedioDePago=pr.IdModalidadDePago
					)--Si no existe la realcion la inserto

--	---Descuentos
--	drop table if exists #Descuentos
--	drop table if exists #descuentosDist
--	SELECT distinct ppd.sku as CodProducto,
--			pv.IdSucursalUnico,
--			p.POferta,
--			p.pventa,
--			p.PPromocion,
--			3 as idModalidadDePago,
--			pv.IdTarjeta,
--			ppd.porcentajedescuento,
--			ppd.idplan,
--			pv.NombrePlan,
--			prv.nombre as nombrePomo,
--			cuotas,
--			coalesce(p.PPromocion, p.pventa)/cuotas as PrecioCuotas,
--			pb.VigenciaDesde,
--			pb.VigenciaHasta,
--			p.cantidad,
--			0 as EsOutlet,
--			pv.Interes,
--			--ROW_NUMBER() OVER(PARTITION BY ppd.sku,pv.IdSucursalUnico,ppd.IDplan ORDER BY cuotas DESC) RN,
--			0 Entrega
--	into #descuentosDist
--	FROM [BazarAvenida].[pppo].[PlanesProductosPromocionesDescuento] ppd
--		inner join  bazaravenida.pppo.PlanesVigentes pv on  ppd.IdPlan=pv.IdPlan
--		inner join BazarAvenida.pppo.PromocionesVigentes prv on ppd.idpromocion=prv.idPromocion and prv.idplataforma is null
--		inner join #precios p on ppd.sku=p.CodProducto and pv.Idsucursalunico=p.Idsucursalunico
--		inner join BazarAvenida.ventas.promocionesbeneficios  pb on prv.idpromocion=pb.id
--		--inner join BazarAvenida.dbo.Sucursal A on pv.IdSucursalUnico=a.IdSucursalUnico
--	where
--		pv.IdTarjeta=5
--		and pv.IdSucursalUnico in (select Idsucursalunico
--									from CartonesPrecios.dbo.EtiquetasPorSucursal
--									where Descuentos=1 and borrado=0)
--		--and ppd.SKU='ACC0000HAX'

--		select *, ROW_NUMBER() OVER(PARTITION BY CodProducto,IdSucursalUnico,IDplan ORDER BY cuotas DESC) RN
--		into #descuentos
--		from #descuentosDist

--	MERGE INTO CartonesPrecios.actualizaciones.detalles AS DE
--		USING (SELECT
--				a.id AS IdArticulos,
--				d.idModalidadDePago AS IdMedioDePago,
--				d.IdTarjeta,
--				d.pventa AS PrecioVenta,
--				d.POferta,
--				d.PPromocion AS PrecioPromocional,
--				d.Idplan AS IdPlan,
--				d.vigenciadesde,
--				d.vigenciaHasta,
--				d.cuotas,
--				d.PrecioCuotas,
--				d.porcentajedescuento,
--				d.cantidad,
--				d.interes,
--				GETDATE() AS fechaAlta
--				,d.Entrega
--	FROM
--				#descuentos as d
--				INNER JOIN CartonesPrecios.Actualizaciones.Articulos as a
--					ON d.codProducto = a.codproducto
--						AND d.idsucursalunico = a.idsucursalunico
--						AND d.esOutlet = a.esoutlet

--		) AS Fu
--			ON De.IdArticulos = Fu.IdArticulos
--			   AND De.IdModalidadDePago = Fu.IdMedioDePago
--			   AND De.IdPlan = Fu.IdPlan
--		WHEN MATCHED and ( De.PrecioVenta != Fu.PrecioVenta --verifico si son diferentes algunos de los campos para actualizar y setear que lo vuelvan a impirimir
--							OR De.PrecioPromocional != Fu.PrecioPromocional
--							or de.CantidadCuotas!=fu.cuotas
--							or de.Idtarjeta!=fu.IdTarjeta
--							or de.cantidad!=fu.cantidad
--							or de.interes!=fu.interes)
--			THEN UPDATE SET
--					PrecioVenta = Fu.PrecioVenta,
--					PrecioPromocional = Fu.PrecioPromocional,
--					PrecioOferta=fu.POferta,
--					CantidadCuotas=fu.cuotas,
--					Idtarjeta=fu.IdTarjeta,
--					PrecioCuotas=fu.PrecioCuotas,
--					vigenteDesde=fu.VigenciaDesde,
--					VigenteHasta=fu.vigenciaHasta,
--					PorcentajeDescuento=fu.porcentajedescuento,
--					interes=fu.interes,
--					--fechaAlta = Fu.fechaAlta,
--					impreso=0,
--					fechaimpresion='',
--					fechamodificacion=getdate(),
--					borrado=0,
--					cantidad=fu.cantidad
--					,Entrega=fu.Entrega
--		WHEN NOT MATCHED BY SOURCE AND IdModalidadDePago=3
--			THEN UPDATE SET de.borrado=1  -- Borra los registros en Destino que no existen en Fuente
--		-- Insertar registros nuevos
--		WHEN NOT MATCHED BY TARGET
--			THEN INSERT (IdArticulos, IdModalidadDePago, PrecioVenta, PrecioPromocional, IdPlan, fechaAlta,CantidadCuotas,PrecioCuotas,VigenteHasta,PorcentajeDescuento,IdTarjeta,impreso,PrecioOferta,cantidad,vigenteDesde, interes,Entrega)
--					VALUES (Fu.IdArticulos, Fu.IdMedioDePago, Fu.PrecioVenta, Fu.PrecioPromocional, Fu.IdPlan, Fu.fechaAlta,fu.cuotas,fu.PrecioCuotas,fu.vigenciaHasta,fu.porcentajedescuento,fu.IdTarjeta,0,fu.POferta,fu.cantidad,fu.VigenciaDesde, fu.interes,Entrega)
--	;
--	--TARJETAS

--	drop table if exists #tarjetas
--  	SELECT distinct ppd.Codigo as CodProducto,
--			a.IdSucursalUnico,
--			p.POferta,
--			p.pventa,
--			p.PPromocion,
--			4 as idModalidadDePago,
--			pv.IdTarjeta,
--			--ppd.porcentajedescuento,
--			ppd.idplan,
--			pv.NombrePlan,
--			--prv.nombre as nombrePomo,
--			ppd.cuotas,
--			coalesce(p.PPromocion, p.pventa)/ppd.cuotas as PrecioCuotas,
--			ep.VigenciaDesde,
--			ep.VigenciaHasta,
--			p.cantidad,
--			a.Outlet as EsOutlet,
--			pv.Interes
--			,0 Entrega
--	into #Tarjetas
--	FROM [BazarAvenida].[dbo].[MaximaCuotaSinInteresPorTarjeta] ppd
--		inner join   bazaravenida.pppo.PlanesVigentes pv on  ppd.IdPlan=pv.IdPlan and ppd.IdSucursalUnico=pv.IdSucursalUnico
--		inner join BazarAvenida.dbo.EspecializacionPlanes ep on ppd.idplan=ep.IdPlan and  pv.Idsucursalunico=ep.IdSucursal
--		--inner join BazarAvenida.pppo.PromocionesVigentes prv on ppd.idpromocion=prv.idPromocion and prv.idplataforma is null
--		inner join #precios p on ppd.codigo=p.CodProducto and pv.Idsucursalunico=p.Idsucursalunico
--		--inner join BazarAvenida.ventas.promocionesbeneficios  pb on prv.idpromocion=pb.id
--		inner join BazarAvenida.dbo.Sucursal A on pv.IdSucursalUnico=a.IdSucursalUnico
--		left join #descuentos d on ppd.Codigo=d.CodProducto and a.IdSucursalUnico=d.IdSucursalUnico --si no existe en descuentos y
--		--tiene habilitado tarjetas lo uso
--	where
--		ppd.IdTarjeta=5
--		and (d.CodProducto is null  and
--		pv.IdSucursalUnico in (select IdsucursalUnico FROM [CartonesPrecios].[dbo].[EtiquetasPorSucursal] where TajetaCreditoSinInteres=1 and borrado=0))
----select * from CartonesPrecios.actualizaciones.detalles where IdModalidadDePago=4

--	MERGE INTO CartonesPrecios.actualizaciones.detalles AS DE
--		USING (SELECT
--				a.id AS IdArticulos,
--				d.idModalidadDePago AS IdMedioDePago,
--				d.IdTarjeta,
--				d.pventa AS PrecioVenta,
--				d.POferta,
--				d.PPromocion AS PrecioPromocional,
--				d.Idplan AS IdPlan,
--				d.vigenciadesde,
--				d.vigenciaHasta,
--				d.cuotas,
--				d.PrecioCuotas,
--				 0 as porcentajedescuento,
--				d.cantidad,
--				d.interes,
--				GETDATE() AS fechaAlta
--				,d.entrega
--			FROM
--				#tarjetas as d
--				INNER JOIN CartonesPrecios.Actualizaciones.Articulos as a
--					ON d.codProducto = a.codproducto
--						AND d.idsucursalunico = a.idsucursalunico
--						AND d.esOutlet = a.esoutlet

--		) AS Fu
--			ON De.IdArticulos = Fu.IdArticulos
--			   AND De.IdModalidadDePago = Fu.IdMedioDePago
--			   AND De.IdPlan = Fu.IdPlan
--		WHEN MATCHED and ( De.PrecioVenta != Fu.PrecioVenta --verifico si son diferentes algunos de los campos para actualizar y setear que lo vuelvan a impirimir
--							OR De.PrecioPromocional != Fu.PrecioPromocional
--							or de.CantidadCuotas!=fu.cuotas
--							or de.Idtarjeta!=fu.IdTarjeta
--							or de.cantidad!=fu.cantidad
--							or de.interes!=fu.interes)
--			THEN UPDATE SET
--					PrecioVenta = Fu.PrecioVenta,
--					PrecioPromocional = Fu.PrecioPromocional,
--					PrecioOferta=fu.POferta,
--					CantidadCuotas=fu.cuotas,
--					Idtarjeta=fu.IdTarjeta,
--					PrecioCuotas=fu.PrecioCuotas,
--					vigenteDesde=fu.VigenciaDesde,
--					VigenteHasta=fu.vigenciaHasta,
--					PorcentajeDescuento=fu.porcentajedescuento,
--					interes=fu.interes,
--					--fechaAlta = Fu.fechaAlta,
--					impreso=0,
--					fechaimpresion='',
--					fechamodificacion=getdate(),
--					borrado=0,
--					cantidad=fu.cantidad,
--					entrega=fu.entrega
--		WHEN NOT MATCHED BY SOURCE AND IdModalidadDePago=4
--			THEN UPDATE SET de.borrado=1  -- Borra los registros en Destino que no existen en Fuente
--		-- Insertar registros nuevos
--		WHEN NOT MATCHED BY TARGET
--			THEN INSERT (IdArticulos, IdModalidadDePago, PrecioVenta, PrecioPromocional, IdPlan, fechaAlta,CantidadCuotas,PrecioCuotas,VigenteHasta,PorcentajeDescuento,IdTarjeta,impreso,PrecioOferta,cantidad,vigenteDesde, interes,entrega)
--					VALUES (Fu.IdArticulos, Fu.IdMedioDePago, Fu.PrecioVenta, Fu.PrecioPromocional, Fu.IdPlan, Fu.fechaAlta,fu.cuotas,fu.PrecioCuotas,fu.vigenciaHasta,fu.porcentajedescuento,fu.IdTarjeta,0,fu.POferta,fu.cantidad,fu.VigenciaDesde, fu.interes,Entrega)
--	;
	--CREDITO PROPIO

	drop table if exists #precioscp
		select *,((pventa-p_costo)/pventa)*100 as Margen into #PreciosCP from #precios where coalesce(pventa,0)>0

	drop table if exists #creditopropio
				select
				p.CodProducto,
				pv.idMedioPAgo,
				null IdTarjeta,
				p.pventa ,
				p.POferta,
				p.PPromocion ,
				pv.Idplan,
				ep.vigenciadesde,
				ep.vigenciaHasta,
				pv.cuotas ,
				p.cantidad,
				ep.interes,
				p.idsucursalunico,
				p.EsOutlet
				,case when sell_fijo>(coalesce(nullif(p.PPromocion,0),nullif(p.POferta,0), NullIf(p.pventa,0))+(coalesce(nullif(p.PPromocion,0),nullif(p.POferta,0), NullIf(p.pventa,0))*ep.interes)/100)*coalesce(s.sel_fac_tp,0)/100     
					then minimo_sel          
					else (coalesce(nullif(p.PPromocion,0),nullif(p.POferta,0), NullIf(p.pventa,0))+(coalesce(nullif(p.PPromocion,0),nullif(p.POferta,0), NullIf(p.pventa,0))*ep.interes)/100)*coalesce(s.sel_fac_tp,0)/100
				end Sellado
				,pn.entrega
				,ep.tasaconentrega
				, (coalesce(nullif(p.PPromocion,0),nullif(p.POferta,0), NullIf(p.pventa,0))) Preciovigente
into #creditoPropio
	from  BazarAvenida.pppo.PlanesVigentes pv
	inner join CartonesPrecios.dbo.Rangos  r on  pv.numero=r.[Plan]
	inner join BazarAvenida.dbo.EspecializacionPlanes ep on pv.idplan=ep.idplan and pv.IdSucursalUnico=ep.idSucursal
	inner join #PreciosCP p on ep.idsucursal=p.idsucursalunico
	inner join BazarAvenida.dbo.planes_nuevo pn on pv.idplan=pn.id
	--left join #descuentos d on p.CodProducto=d.CodProducto and p.IdSucursalUnico=d.IdSucursalUnico
	--left join #Tarjetas t on p.CodProducto=t.CodProducto and p.IdSucursalUnico=t.IdSucursalUnico
	inner join BazarAvenida.dbo.Sucursal s on  p.idsucursalunico=s.idsucursalunico
	where pv.IdMedioPago=5 --and p.pventa between r.desde and r.hasta
	/*and d.CodProducto is null and t.CodProducto is null and*/ and  pv.idsucursalunico in (select IdsucursalUnico FROM [CartonesPrecios].[dbo].[EtiquetasPorSucursal] where  creditopropio=1 and borrado=0)
	and coalesce(nullif(p.PPromocion,0),nullif(p.POferta,0), NullIf(p.pventa,0)) between r.desde and r.hasta
	and ep.borrado=0 and r.borrado=0

--select update  de set de.entrega=fu.entrega from CartonesPrecios.actualizaciones.detalles de
--inner join #tmp fu ON De.IdArticulos = Fu.IdArticulos
--			   AND De.IdModalidadDePago = Fu.IdMedioDePago
--			   AND De.IdPlan = Fu.IdPlan

MERGE INTO CartonesPrecios.actualizaciones.detalles AS DE
		USING (SELECT  a.codproducto,
				a.id AS IdArticulos,
				cp.idMedioPAgo AS IdMedioDePago,
				null IdTarjeta,
				cp.pventa AS PrecioVenta,
				cp.POferta,
				cp.PPromocion AS PrecioPromocional,
				cp.Idplan AS IdPlan,
				cp.vigenciadesde,
				cp.vigenciaHasta,
				cp.cuotas,
				case when cp.entrega=1 then (Preciovigente-(Preciovigente*cp.tasaconentrega))*(1+(cp.Interes/100))/(cp.cuotas)
					else (Preciovigente*(1+(cp.Interes/100)))/cp.cuotas end as PrecioCuotas,
				 0 as porcentajedescuento,
				cp.cantidad,
				cp.Interes,
				cp.sellado,
				cp.entrega,
				GETDATE() AS fechaAlta
			FROM
				#CreditoPropio as cp
				INNER JOIN CartonesPrecios.Actualizaciones.Articulos as a
					ON cp.codProducto = a.codproducto
						AND cp.idsucursalunico = a.idsucursalunico
						AND cp.esOutlet = a.esoutlet


		) AS Fu
			ON De.IdArticulos = Fu.IdArticulos
			   AND De.IdModalidadDePago = Fu.IdMedioDePago
			   AND De.IdPlan = Fu.IdPlan
		WHEN MATCHED and ( De.PrecioVenta != Fu.PrecioVenta --verifico si son diferentes algunos de los campos para actualizar y setear que lo vuelvan a impirimir
							OR De.PrecioPromocional != Fu.PrecioPromocional
							or de.CantidadCuotas!=fu.cuotas
							or de.cantidad!=fu.cantidad
							or de.PrecioCuotas!=cast(fu.PrecioCuotas as decimal(16,2))
							or de.entrega!=fu.entrega
							)
			THEN UPDATE SET
					PrecioVenta = Fu.PrecioVenta,
					PrecioPromocional = Fu.PrecioPromocional,
					PrecioOferta=fu.POferta,
					CantidadCuotas=fu.cuotas,
					Idtarjeta=fu.IdTarjeta,
					PrecioCuotas=fu.PrecioCuotas,
					vigenteDesde=fu.VigenciaDesde,
					VigenteHasta=fu.vigenciaHasta,
					PorcentajeDescuento=fu.porcentajedescuento,
					interes=fu.interes,
					--fechaAlta = Fu.fechaAlta,
					impreso=0,
					fechaimpresion='',
					fechamodificacion=getdate(),
					borrado=0,
					cantidad=fu.cantidad,
					sellado=fu.Sellado,
					entrega=fu.entrega
		WHEN NOT MATCHED BY SOURCE AND IdModalidadDePago=5
			THEN UPDATE SET de.borrado=1  -- Borra los registros en Destino que no existen en Fuente
		-- Insertar registros nuevos
		WHEN NOT MATCHED BY TARGET
			THEN INSERT (IdArticulos, IdModalidadDePago, PrecioVenta, PrecioPromocional, IdPlan, fechaAlta,CantidadCuotas,PrecioCuotas,VigenteHasta,PorcentajeDescuento,IdTarjeta,impreso,PrecioOferta,cantidad,vigenteDesde, interes,Sellado, entrega)
					VALUES (Fu.IdArticulos, Fu.IdMedioDePago, Fu.PrecioVenta, Fu.PrecioPromocional, Fu.IdPlan, Fu.fechaAlta,fu.cuotas,fu.PrecioCuotas,fu.vigenciaHasta,fu.porcentajedescuento,fu.IdTarjeta,0,fu.POferta,fu.cantidad,fu.VigenciaDesde, fu.interes,Fu.Sellado,fu.entrega)
	;

	--CONTADO

					MERGE INTO CartonesPrecios.actualizaciones.detalles AS De
		USING (
						SELECT
					a.id AS IdArticulos,
					p.idModalidadDePago AS IdMedioDePago,
					p.pventa AS PrecioVenta,
					p.POferta ,
					p.PPromocion AS PrecioPromocional,
					p.Idplan AS IdPlan,
					GETDATE() AS fechaAlta,
					p.cantidad
				FROM #precios AS p
					INNER JOIN cartonesprecios.Actualizaciones.Articulos AS a
						ON p.codProducto = a.codproducto
							AND p.idsucursalunico = a.idsucursalunico
							AND p.esOutlet = a.esoutlet

			--	WHERE a.id not in (select idArticulos from CartonesPrecios.actualizaciones.detalles where idModalidadDePago in (3,4,5) and borrado=0)--si no tienen una modalidad de pago les coloco contado
				--p.IdSucursalUnico in (select Idsucursalunico
				--					from CartonesPrecios.dbo.EtiquetasPorSucursal
				--					where Descuentos=0 and TajetaCreditoSinInteres=0 and borrado=0)
			) AS Fu
					ON De.IdArticulos = Fu.IdArticulos
					AND De.IdModalidadDePago = Fu.IdMedioDePago
					AND De.IdPlan = Fu.IdPlan

		WHEN MATCHED AND ( De.PrecioVenta != Fu.PrecioVenta or --verifico si son diferentes algunos de los campos para actualizar y setear que lo vuelvan a impirimir
							De.PrecioPromocional != Fu.PrecioPromocional or de.cantidad!=fu.cantidad )
			THEN UPDATE SET
					PrecioVenta = Fu.PrecioVenta,
					PrecioPromocional = Fu.PrecioPromocional,
					PrecioOferta=fu.POferta,
					fechaAlta = Fu.fechaAlta,
					impreso=0,
					fechaimpresion='',
					fechamodificacion=getdate(),
					borrado=0,
					cantidad=fu.cantidad
		WHEN NOT MATCHED BY SOURCE  and IdModalidadDePago=1 THEN
			  UPDATE SET de.borrado=1 -- Borra los registros en Destino que no existen en Fuente
			-- Insertar registros nuevos
		WHEN NOT MATCHED BY TARGET THEN
			INSERT (IdArticulos, IdModalidadDePago, PrecioVenta, PrecioPromocional, IdPlan, fechaAlta,impreso,PrecioOferta,cantidad, interes)
				VALUES (Fu.IdArticulos, Fu.IdMedioDePago, Fu.PrecioVenta, Fu.PrecioPromocional, Fu.IdPlan, Fu.fechaAlta,0,fu.POferta,fu.cantidad,0)
	;

	--alter table cartonesprecios.actualizaciones.detalles
	--add Sellado decimal(12,2)

	--- planes 800 cargo la info de las novedades(hace que hacer el trakeo de la tabla ProductosDeOfertas)
	drop table if exists #plan800
	SELECT distinct
		pdo.CodigoProducto
		,pdo.Id as IdPlan
		,tof.Nombre as NombrePlan
		,2 as IdModalidadDePago
		,pdo.PrecioLista
		,pdo.PrecioOferta
		,PrecioReferencia
		,pdo.Interes
		,pdo.CantidadCuotas as Cuotas
		,co.VigenciaDesde
		,co.VigenciaHasta
		,s.IdSucursalUnico
		,s.Outlet
		,pdo.preciocuotas
		,Diferimiento
		,case when sell_fijo>(PrecioReferencia+(PrecioReferencia*pdo.Interes)/100)*coalesce(s.sel_fac_tp,0)/100
				then minimo_sel
					else (PrecioReferencia+(PrecioReferencia*pdo.Interes)/100)*coalesce(s.sel_fac_tp,0)/100  end Sellado
		,co.Entrega
		--,PrecioReferencia+
	into #plan800
	from BazarAvenida.dbo.ConfiguracionOfertas co
		JOIN BazarAvenida.dbo.TipoOfertas tof on co.TipoOfertaId=tof.Id
		LEFT OUTER JOIN BazarAvenida.dbo.SucursalConfiguracionOfertas sco on co.id=sco.configuracionoferta_id
		LEFT OUTER JOIN BazarAvenida.dbo.productodeofertas pdo on co.id=pdo.configuracionoferta_id
		CROSS JOIN (SELECT a.IdSucursalUnico,outlet,sel_fac_tp,sell_fijo,minimo_sel

					FROM BazarAvenida.dbo.Sucursal a
						LEFT OUTER JOIN BazarAvenida.dbo.PlataformasDepositos b on a.IdSucursalUnico=b.IdSucursalUnico
					WHERE a.cerrado=0
						AND a.venta=1
						AND a.c_distrib=0
						AND b.IdSucursalUnico IS NULL) as s
	WHERE
		co.TipoOfertaId=4
		AND CURRENT_TIMESTAMP BETWEEN co.VigenciaDesde AND co.VigenciaHasta
		AND (co.TodasLasSucursales=1 OR co.TodasLasSucursales=0 AND (sco.Sucursal_Id=s.IdSucursalUnico))
		AND COALESCE(co.Borrado,0)=0
		AND COALESCE(sco.Borrado,0)=0
		AND COALESCE(pdo.Borrado,0)=0



	--ahi va merge o verificacion de existencia para insertar

	MERGE INTO actualizaciones.articulos AS De USING #Plan800 AS Fu
			ON De.codproducto = Fu.CodigoProducto
				AND De.IdSucursalUnico = Fu.IdSucursalUnico
				and De.EsOutlet = Fu.outlet
		WHEN NOT MATCHED BY TARGET THEN
				INSERT (codproducto, IdSucursalUnico, EsOutlet)
					VALUES (Fu.CodigoProducto, Fu.IdSucursalUnico, Fu.outlet)
	;

	--aca va Merge o verificacion
	--insert into Actualizaciones.RelacionMedioDePagoPlanes(Idplan,IdMedioDePago)
	--select a.Idplan, a.IdModalidadDePago
	--from #plan800 as a
	--	left outer join Actualizaciones.RelacionMedioDePagoPlanes as rpp on rpp.IdPlan=a.IdPlan AND rpp.IdMedioDePago=a.IdModalidadDePago
	--WHERE rpp.IdPlan is null and rpp.IdMedioDePago is null
	--group by a.IdPlan, a.IdModalidadDePago

	--inserto los detalles para los planes 800
	;with CTE_tmp800 as (
		SELECT distinct
			a.id AS IdArticulos,
			p.IdModalidadDePago,
			coalesce(p.PrecioLista, coalesce(pp.POferta, coalesce(pp.PPromocion, pp.PVenta))) AS PrecioVenta,
			p.PrecioOferta,
			p.PrecioReferencia AS PrecioPromocional,
			p.vigenciadesde,
			p.VigenciaHasta AS VigenteHasta,
			p.Cuotas AS CantidadCuotas,
			p.IdPlan,
			p.PrecioCuotas,
			pp.cantidad,
			p.diferimiento,
			p.interes
			,Sellado
			,p.entrega
		FROM
			#plan800 as p
			INNER JOIN Actualizaciones.Articulos AS a
				ON p.CodigoProducto = a.codproducto
					AND p.IdSucursalUnico = a.IdSucursalUnico
					AND p.outlet = a.EsOutlet
			INNER JOIN #precios AS pp
				ON p.CodigoProducto = pp.CodProducto
					AND p.Idsucursalunico = pp.Idsucursalunico
					AND a.EsOutlet = pp.EsOutlet
		WHERE p.outlet = 0
	)
	MERGE INTO Actualizaciones.Detalles AS De USING CTE_tmp800 AS Fu
				ON De.IdArticulos = Fu.IdArticulos
					AND De.IdModalidadDePago = Fu.IdModalidadDePago
					and De.idplan=Fu.idplan
			-- Actualizar registros existentes
			WHEN MATCHED and ( --verifico si son diferentes algunos de los campos para actualizar y setear que lo vuelvan a impirimir
					De.PrecioVenta != Fu.PrecioVenta
					or De.PrecioPromocional != Fu.PrecioPromocional
					or De.VigenteHasta != Fu.VigenteHasta
					or De.CantidadCuotas != Fu.CantidadCuotas
					or de.PrecioCuotas!=fu.PrecioCuotas
					or de.cantidad!=fu.cantidad
					or de.Diferimiento!=fu.diferimiento
					or de.Interes!=fu.Interes) --and de.borrado=0
				THEN
				UPDATE SET
					PrecioVenta = Fu.PrecioVenta,
					PrecioPromocional = Fu.PrecioPromocional,
					PrecioOferta=fu.PrecioOferta,
					vigenteDesde=fu.vigenciaDesde,
					VigenteHasta = Fu.VigenteHasta,
					CantidadCuotas = Fu.CantidadCuotas,
					impreso=0,
					fechaimpresion='',
					fechamodificacion=getdate(),
					borrado=0,
					PrecioCuotas=fu.PrecioCuotas,
					cantidad=fu.cantidad,
					Diferimiento=fu.diferimiento,
					Interes=fu.interes,
					sellado=fu.sellado,
					Entrega=fu.Entrega
			-- Insertar registros nuevos
			WHEN NOT MATCHED BY TARGET THEN
				INSERT (IdArticulos, IdModalidadDePago, PrecioVenta, PrecioPromocional, VigenteHasta, CantidadCuotas, IdPlan,fechaAlta, borrado,PrecioOferta,VigenteDesde,PrecioCuotas,cantidad,Diferimiento, interes,sellado,Entrega)
				VALUES (Fu.IdArticulos, Fu.IdModalidadDePago, Fu.PrecioVenta, Fu.PrecioPromocional, Fu.VigenteHasta, Fu.CantidadCuotas, Fu.IdPlan,getdate(),0,fu.PrecioOferta, VigenciaDesde,fu.PrecioCuotas,fu.cantidad,diferimiento, Fu.interes,fu.sellado,Entrega)
	;

	update d
		set d.borrado=1
	from Actualizaciones.Detalles AS d
		left outer join (
				SELECT
					a.id AS IdArticulos,
					IdModalidadDePago,
					COALESCE(PrecioOferta, PrecioLista) AS PrecioVenta,
					PrecioReferencia AS PrecioPromocional,
					VigenciaHasta AS VigenteHasta,
					Cuotas AS CantidadCuotas,
					IdPlan
				FROM
					#plan800 p
				INNER JOIN
					Actualizaciones.Articulos a
					ON p.CodigoProducto = a.codproducto
					   AND p.IdSucursalUnico = a.IdSucursalUnico
					   AND p.outlet = a.EsOutlet
					) AS Fu
				ON D.IdArticulos = Fu.IdArticulos
					AND D.IdModalidadDePago = Fu.IdModalidadDePago and D.idplan=Fu.idplan
	WHERE
		fu.IdPlan IS NULL
		AND D.IdModalidadDePago=2
	-------------------------------------------------------------------------------------------------------
	---- Esto es para agregar las subfamilias que van creando y no se actualizan en el sistemaprecios.
	-------------------------------------------------------------------------------------------------------
	INSERT INTO CartonesPrecios.dbo.Familias(CodFamilia, Descripcion, IdPago)
	SELECT sf.codigo, sf.descrip, 1 as IdPago --- contado.
	FROM #precios p
		JOIN BazarAvenida.dbo.subfam sf on p.CodFamilia=sf.codigo
		LEFT OUTER JOIN CartonesPrecios.dbo.Familias f on p.CodFamilia=f.CodFamilia
	WHERE f.CodFamilia IS NULL
	GROUP BY sf.codigo, sf.descrip

		update Actualizaciones.Detalles  set prioridad=0

	update d set d.prioridad=1  from Actualizaciones.Detalles d inner join (
	select ROW_NUMBER() OVER(PARTITION BY IdArticulos ORDER BY mdp.prioridad asc) RN ,d.* from actualizaciones.detalles d
	inner join [CartonesPrecios].[Actualizaciones].[ModalidadDePago] mdp on d.IdModalidadDePAgo=mdp.id) a
	on d.id=a.id
	where rn=1

	drop table if exists #Tarjetas
	drop table if exists #contado
	drop table if exists #descuentosDist
	drop table if exists #descuentos
	drop table if exists #plan800
	drop table if exists #precios
	drop table if exists #PreciosCp
	delete from Actualizaciones.Detalles where borrado=1
END

GO

