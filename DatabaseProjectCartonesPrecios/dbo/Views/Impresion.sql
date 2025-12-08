



CREATE view [dbo].[Impresion] -- where IdModalidadDePago=5 and IdSucursalUnico=1
AS
SELECT --distinct   
    A.Id AS IdDetalle, 
    A.IdModalidadDePago, 
    E.codigo, 
    A.FechaModificacion, 
    COALESCE(UPPER(pad.NombreLargo), 
             IIF(e.IdReglaDescripcionEstandarizada IS NOT NULL OR e.IdReglaDescripcionEstandarizada <> 245, 
                 UPPER(e.DescripcionEstandarizada), 
                 UPPER(BazarAvenida.dbo.CorregirTitulo(e.descrip, RTRIM(M.descripcionmarca), e.id_subfamilia))
             )
    ) AS Titulo, 
    COALESCE(CAST(co.detalle AS varchar(800)), pad.DescripcionAmpliada, E.DescripcionEstandarizada, E.descrip) AS Descripcion, 
    p.pais AS origen, 
    '' AS TextoAleatorio, 
    E.rotacion, 
    IIF(A.PrecioOferta != 0, 1, 0) AS EsOferta, 
    da.EsOutlet, 
    IIF(A.PrecioPromocional < 1000 OR A.PrecioVenta < 1000, 1, 0) AS SoloContado, 
    IIF(pi.thumb IS NOT NULL, CONCAT('http://www.megatone.net', pi.thumb), '') AS Foto, 
    m.descripcionmarca AS Marca, 
    IIF(e.Id_Marca IS NOT NULL, CONCAT('/images/marcas/', e.Id_Marca, '.png'), '') AS LogoMarca, 
    da.EsOutlet AS EstadoOutlet, 
    'A' AS Merckup, 
    '/qr2/' + LEFT(LOWER(E.codigo), 1) + '/' + LOWER(E.codigo) + '.png' AS Qr, 
    1 AS IdLegales, 
    1 AS IdLeyendas, 
    NULL AS IdUsusario, 
    da.IdSucursalUnico, 
    ISNULL(A.Cantidad, 1) AS Muestra, 
    A.FechaImpresion, 
    A.Impreso, 
    f.IdFormato, 
    A.PrecioVenta AS PVenta, 
    CASE 
    when A.IdModalidadDePago=1 then ( case WHEN A.PrecioOferta IS NULL OR A.PrecioOferta = 0 
        THEN A.PrecioPromocional
    ELSE A.PrecioOferta
	END				)	else A.PrecioOferta end
	AS PPromocion, 
    A.PrecioOferta AS POferta, 
    atr.atributo1, atr.atributo2, atr.atributo3, atr.atributo4, 
    A.VigenteDesde, A.VigenteHasta, 
     A.CantidadCuotas , 
    A.PorcentajeDescuento, 
    COALESCE(A.PrecioCuotas, 0) AS PrecioPorCuota, 
    COALESCE(A.Sellado, 0) AS sellado, 
    A.Diferimiento, 
    A.Interes, 
    case when A.IdModalidadDePago in (1,3,4,5) then 1 else 0 end AS EsEscalerita, 
    A.Entrega AS ConEntrega, 
    E.id_subfamilia AS IdSubFamilia,
	a.Prioridad,
	a.PrecioSinImp,
	pv.NombreTarjeta Tarjeta,
	pv.NombreBanco as Banco,
	(1 + ((COALESCE(e.alic_imp, 0) + COALESCE(ta.alicuota, 0)) / 100))  as CoeficientePrecioSinImp

FROM Actualizaciones.Detalles AS A with(nolock)
INNER JOIN Actualizaciones.Articulos AS da with(nolock)
    ON A.IdArticulos = da.Id 
INNER JOIN BazarAvenida.dbo.Mercade AS E with(nolock)
    ON da.CodProducto = E.codigo COLLATE SQL_Latin1_General_CP1_CI_AS 
    AND E.baja = 0 
LEFT JOIN (
    SELECT Id, cod_merc, cod_pais 
    FROM BazarAvenida.dbo.PaisOrig 
    WHERE borrado = 0
) AS pg 
    ON E.codigo = pg.cod_merc 
LEFT JOIN BazarAvenida.dbo.Paises AS p 
    ON pg.cod_pais = p.codigo 
LEFT JOIN BazarAvenida.dbo.ProductosImagenes AS PI with(nolock)
    ON E.codigo = PI.codigo 
    AND PI.principal = 1 
LEFT JOIN dbo.Familias AS f 
    ON E.id_subfamilia = f.CodFamilia 
LEFT JOIN Actualizaciones.AtributosPivoteados AS atr 
    ON da.CodProducto = atr.CodProducto 
LEFT JOIN MegatoneWeb.dbo.ProductosActualizadosDepurada AS pad  with(nolock)
    ON E.codigo = pad.CodProducto 
LEFT JOIN BazarAvenida.dbo.Marcas AS m 
    ON E.id_marca = m.codigomarca 
LEFT JOIN BazarAvenida.dbo.Comenta AS co 
    ON E.codigo = co.codigo
left join [Actualizaciones].[ArticulosPlanesTarjetas] APT 
	on a.IdArticulos=apt.idArticulos
left join  [BazarAvenida].[pppo].[PlanesVigentes] pv with(nolock) on apt.idplan=pv.IdPlan  and da.IdSucursalUnico=pv.IdSucursalUnico

left join Bazaravenida.dbo.Tipo_AlicuotaIva AS ta ON e.id_alic_iva = ta.id

WHERE A.Borrado = 0 --and IdModalidadDePago=4 and  da.IdSucursalUnico=1

GO

EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'Impresion';


GO

EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[41] 4[20] 2[22] 3) )"
      End
      Begin PaneConfiguration = 1
         NumPanes = 3
         Configuration = "(H (1 [50] 4 [25] 3))"
      End
      Begin PaneConfiguration = 2
         NumPanes = 3
         Configuration = "(H (1 [50] 2 [25] 3))"
      End
      Begin PaneConfiguration = 3
         NumPanes = 3
         Configuration = "(H (4 [30] 2 [40] 3))"
      End
      Begin PaneConfiguration = 4
         NumPanes = 2
         Configuration = "(H (1 [56] 3))"
      End
      Begin PaneConfiguration = 5
         NumPanes = 2
         Configuration = "(H (2 [66] 3))"
      End
      Begin PaneConfiguration = 6
         NumPanes = 2
         Configuration = "(H (4 [50] 3))"
      End
      Begin PaneConfiguration = 7
         NumPanes = 1
         Configuration = "(V (3))"
      End
      Begin PaneConfiguration = 8
         NumPanes = 3
         Configuration = "(H (1[56] 4[18] 2) )"
      End
      Begin PaneConfiguration = 9
         NumPanes = 2
         Configuration = "(H (1 [75] 4))"
      End
      Begin PaneConfiguration = 10
         NumPanes = 2
         Configuration = "(H (1[66] 2) )"
      End
      Begin PaneConfiguration = 11
         NumPanes = 2
         Configuration = "(H (4 [60] 2))"
      End
      Begin PaneConfiguration = 12
         NumPanes = 1
         Configuration = "(H (1) )"
      End
      Begin PaneConfiguration = 13
         NumPanes = 1
         Configuration = "(V (4))"
      End
      Begin PaneConfiguration = 14
         NumPanes = 1
         Configuration = "(V (2))"
      End
      ActivePaneConfig = 0
   End
   Begin DiagramPane = 
      Begin Origin = 
         Top = -384
         Left = 0
      End
      Begin Tables = 
         Begin Table = "A"
            Begin Extent = 
               Top = 390
               Left = 38
               Bottom = 520
               Right = 239
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "da"
            Begin Extent = 
               Top = 390
               Left = 277
               Bottom = 520
               Right = 451
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "E"
            Begin Extent = 
               Top = 522
               Left = 38
               Bottom = 652
               Right = 300
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "pg"
            Begin Extent = 
               Top = 654
               Left = 38
               Bottom = 784
               Right = 208
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "p"
            Begin Extent = 
               Top = 654
               Left = 246
               Bottom = 767
               Right = 416
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "PI"
            Begin Extent = 
               Top = 768
               Left = 246
               Bottom = 898
               Right = 436
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "f"
            Begin Extent = 
               Top = 786
               Left = 38
               Bottom = 916
               Right = 219
            End
            DisplayFlags = 280
            TopColumn = 0
     ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'Impresion';


GO

EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'    End
         Begin Table = "atr"
            Begin Extent = 
               Top = 900
               Left = 257
               Bottom = 1030
               Right = 427
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "pad"
            Begin Extent = 
               Top = 390
               Left = 918
               Bottom = 520
               Right = 1142
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "m"
            Begin Extent = 
               Top = 390
               Left = 697
               Bottom = 520
               Right = 880
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "co"
            Begin Extent = 
               Top = 390
               Left = 489
               Bottom = 520
               Right = 659
            End
            DisplayFlags = 280
            TopColumn = 0
         End
      End
   End
   Begin SQLPane = 
   End
   Begin DataPane = 
      Begin ParameterDefaults = ""
      End
      Begin ColumnWidths = 39
         Width = 284
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
      End
   End
   Begin CriteriaPane = 
      Begin ColumnWidths = 11
         Column = 1440
         Alias = 900
         Table = 1170
         Output = 720
         Append = 1400
         NewValue = 1170
         SortType = 1350
         SortOrder = 1410
         GroupBy = 1350
         Filter = 1350
         Or = 1350
         Or = 1350
         Or = 1350
      End
   End
End
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'Impresion';


GO

