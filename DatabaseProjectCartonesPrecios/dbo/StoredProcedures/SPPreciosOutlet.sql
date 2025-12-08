

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE   PROCEDURE [dbo].[SPPreciosOutlet]
(
--declare
	-- Add the parameters for the function here
	@IdSucursalUnico int 
	,@IdUsuario int
	,@EsOutlet bit
	,@ListaCodigos varchar(max)
)
AS 
BEGIN 

	-- Fill the table variable with the rows for your result set

	DECLARE
	@salida TABLE 
	(
		-- Add the column definitions for the TABLE variable here
		[Descrip] [nvarchar](100) NULL,
		[Codigo] [char](10) NOT NULL,
		[IdSubFamilia] [int] NULL,
		[PVenta] [decimal](10, 2) NULL,
		[id_marca] [int] NULL,
		[CodigoBarra] [bigint] NULL,
		[Descripcion] [varchar](max) NULL,
		[Formato] [varchar](50) NULL,
		[PPromocion] [decimal](10, 2) NULL,
		[POferta] [decimal](10, 2) NULL,
		[cod_gar_ex] [char](5) NULL,
		[rotacion] [int] NULL,
		[TipoCarton] [varchar](50) NULL,
		[CodigoSAP] [bigint] NULL,
		[PCosto] [decimal](10, 2) NULL,
		[Pais] [nvarchar](25) NULL,
--		[BolsaCuotas] [varchar](81) NULL,
		[Plan800] [varchar](123) NULL,
		[PlanCatalogo] [varchar](143) NULL,
		[PlanCatalogoSucursal] [varchar](143) NULL,
		[Foto] [varchar](max) NULL,
		[Sucursal] [int] NULL,
		[dep_ori] [char](4) NULL,
		[cod_pro] [char](10) NULL,
		[est_outlet] [char](1) NULL,
		[comp_ing] [char](15) NULL,
		[comp_sal] [char](15) NULL,
		[factura] [char](15) NULL,
		[trasp_fac] [char](15) NULL,
		[not_devo] [char](15) NULL,
		[not_cred] [char](15) NULL,
		[cerrado] [bit] NULL,
		[id_mov] [int] NULL,
		[obs] [nvarchar](100) NULL,
		[fec_modi] [datetime] NULL,
		[fec_ing] [datetime] NULL,
		[fec_sal] [datetime] NULL,
		[POutlet] [decimal](10, 2) NULL
	)
	
--	declare @Sucursal int = (select codigo from BazarAvenida.dbo.Sucursal where IdSucursalUnico=@IdSucursalUnico)
	declare @Sucursal int, @Deposito int
	select @sucursal= codigo, @deposito=nro_dep 
	from BazarAvenida.dbo.sucursal
	where IdSucursalUnico=@IdSucursalUnico

	
	declare @Codigos table(codigo varchar(20));
	insert into @Codigos(codigo)
	select cast(value as varchar)
	from string_split(replace(replace(replace(@ListaCodigos,';',' '),',',' '),'  ',' '),' ')

	drop table if exists #tmp
	SELECT 
		M.Descrip
		,M.codigo
		,M.id_subfamilia
		,M.p_venta
		,M.id_marca
		,M.cod_bar
		,CONVERT(VarChar(Max),D.descripcionAmpliada) as Descripcion
		,FO.Descripcion as Formato
		,BazarAvenida.dbo.BuscaPrecio('promo',M.Codigo,@Sucursal,0) as PPromocion
		,BazarAvenida.dbo.BuscaPrecio('oferta',M.codigo,@Sucursal,0) as POferta
		,M.cod_gar_ex
		,M.rotacion
		,Pa.Descripcion as TipoCarton
		,M.codigosap
		,M.p_costo
		,(SELECT TOP 1 Paises.pais 
			FROM BazarAvenida.dbo.Paisorig 
				INNER JOIN BazarAvenida.dbo.Paises on (Paisorig.cod_pais = Paises.codigo) 
			where Paisorig.cod_merc = M.Codigo) as Pais
/*		,(SELECT TOP 1 (CodProducto + '/' + Convert(varchar,NroPlan)) 
			FROM CartonesPrecios.dbo.Precios_BolsaCuotas 
			WHERE CodProducto = M.codigo) as BolsaCuotas
*/
		,(Select top 1 convert(varchar,cant_cuot) + '|' + convert(varchar,imp_cuota) + '|' + convert(varchar,tea) + '|' + convert(varchar,entrega) 
			from bazaravenida.dbo.plan800 
			where codigo = M.Codigo COLLATE SQL_Latin1_General_CP1_CI_AS 
				and Convert(Date,GetDate()) between fec_desde and fec_hasta 
				and borrado = 0 
				and entrega = 1 
				and BazarAvenida.dbo.Alcance(Alcance,@Sucursal) = 1 
				and id_pr_ofer not in (292,21320,21661,21979,22437,22199,23066,23484)
				and ((@IdUsuario in (12, 40) and id_pr_ofer not in (22214,22215)) OR (@IdUsuario not in (12, 40)))
			order by nivel desc, fec_desde desc) as Plan800
		,(SELECT TOP 1 (Convert(Varchar,NroPlan) + '/' + Convert(Varchar,Cft) + '/' + Convert(Varchar,Tea) + '/' + LeyendaPago) 
			FROM CartonesPrecios.dbo.Catalogo 
			WHERE coalesce(IdSucursalUnico,0) = 0 
				And CodProducto = M.Codigo 
				And Convert(Date,GetDate()) between FechaDesde and FechaHasta) as PlanCatalogo
		,(SELECT TOP 1 (Convert(Varchar,NroPlan) + '/' + Convert(Varchar,Cft) + '/' + Convert(Varchar,Tea) + '/' + LeyendaPago) 
			FROM CartonesPrecios.dbo.Catalogo 
			WHERE IdSucursalUnico = @IdSucursalUnico --@IdUsuario 
				And CodProducto = M.Codigo 
				And Convert(Date,GetDate()) between FechaDesde and FechaHasta) as PlanCatalogoSucursal
		,(SELECT TOP 1 thumb 
			FROM BazarAvenida.dbo.ProductosImagenes 
			where codigo = M.Codigo and principal = 1) as Foto
	into #tmp
	FROM BazarAvenida.dbo.Mercade M 
		LEFT JOIN MegatoneWeb.dbo.ProductosActualizados D ON (M.codigo = D.CodProducto) 
		INNER JOIN CartonesPrecios.dbo.Familias F ON (F.CodFamilia = M.id_subfamilia) 
		INNER JOIN CartonesPrecios.dbo.Formatos FO ON (F.IdFormato = FO.IdFormato) 
		INNER JOIN CartonesPrecios.dbo.Pagos Pa ON (F.IdPago = Pa.IDPago)
		INNER JOIN @Codigos c on M.codigo=c.codigo
	
	IF @EsOutlet=1
		BEGIN
			insert into @salida([Descrip]
		  ,[codigo]
		  ,[idsubfamilia]
		  ,[pventa]
		  ,[id_marca]
		  ,[CodigoBarra]
		  ,[Descripcion]
		  ,[Formato]
		  ,[PPromocion]
		  ,[POferta]
		  ,[cod_gar_ex]
		  ,[rotacion]
		  ,[TipoCarton]
		  ,[codigosap]
		  ,[pcosto]
		  ,[Pais]
--		  ,[BolsaCuotas]
		  ,[Plan800]
		  ,[PlanCatalogo]
		  ,[PlanCatalogoSucursal]
		  ,[Foto]
		  ,[sucursal]
		  ,[dep_ori]
		  ,[cod_pro]
		  ,[est_outlet]
		  ,[comp_ing]
		  ,[comp_sal]
		  ,[factura]
		  ,[trasp_fac]
		  ,[not_devo]
		  ,[not_cred]
		  ,[cerrado]
		  ,[id_mov]
		  ,[obs]
		  ,[fec_modi]
		  ,[fec_ing]
		  ,[fec_sal]
		  ,[POutlet]) 
			select *
				,OU.Est_outlet
				,CartonesPrecios.dbo.PrecioOutlet(OU.est_outlet,
													BazarAvenida.dbo.BuscaPrecio('promo',t.Codigo,@Sucursal,t.p_venta),
													BazarAvenida.dbo.BuscaPrecio('precio',t.Codigo,@Sucursal,t.p_venta),
													'contado') As P_Outlet
			from #tmp t
				INNER JOIN BazarAvenida.dbo.MovesOut OU 
					ON t.Codigo = OU.Cod_Pro AND OU.Sucursal = @Sucursal and cast(right(rtrim(OU.dep_ori),2) as int) = @Deposito
				inner join ( --- esto es para quedarme con los productos que tienen stock en la sucursal en particular.
						select s.codigo
						from BazarAvenida.dbo.Stock s
							join BazarAvenida.dbo.SucursalesDepositos sd 
								on s.sucursal=sd.CodigoSucursal
						where
							sd.codigosucursal=@Sucursal
							and sd.NroDeposito=@Deposito
							and cantidad>0
							and case when isnumeric(right(rtrim(s.lugar),2))=1 then right(rtrim(s.lugar),2) else -1 end in (sd.NroDeposito,sd.vta_aso,sd.out_aso,sd.ext_aso,sd.emp_aso)
							group by s.codigo
					) s on t.codigo=s.codigo
--
			--WHERE 
				--t.Codigo IN (SELECT Codigo FROM BazarAvenida.dbo.Stock WHERE Sucursal = @Sucursal AND Cantidad > 0 AND Cerrado = 0) 

		END
	ELSE
		BEGIN
			insert into @Salida ([Descrip]
		  ,[codigo]
		  ,[idsubfamilia]
		  ,[pventa]
		  ,[id_marca]
		  ,[CodigoBarra]
		  ,[Descripcion]
		  ,[Formato]
		  ,[PPromocion]
		  ,[POferta]
		  ,[cod_gar_ex]
		  ,[rotacion]
		  ,[TipoCarton]
		  ,[codigosap]
		  ,[pcosto]
		  ,[Pais]
		  --,[BolsaCuotas]
		  ,[Plan800]
		  ,[PlanCatalogo]
		  ,[PlanCatalogoSucursal]
		  ,[Foto])
			select [Descrip]
		  ,[codigo]
		  ,[id_subfamilia]
		  ,[p_venta]
		  ,[id_marca]
		  ,[cod_bar]
		  ,[Descripcion]
		  ,[Formato]
		  ,[PPromocion]
		  ,[POferta]
		  ,[cod_gar_ex]
		  ,[rotacion]
		  ,[TipoCarton]
		  ,[codigosap]
		  ,[p_costo]
		  ,[Pais]
		  --,[BolsaCuotas]
		  ,[Plan800]
		  ,[PlanCatalogo]
		  ,[PlanCatalogoSucursal]
		  ,[Foto]
			from #tmp
		END

	select *
	from @salida
END

GO

