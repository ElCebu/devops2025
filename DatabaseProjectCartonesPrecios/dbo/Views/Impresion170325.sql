


CREATE VIEW [dbo].[Impresion170325]
AS
SELECT DISTINCT 
                         A.Id AS IdDetalle, A.IdModalidadDePago, E.codigo, A.FechaModificacion, COALESCE (UPPER(pad.NombreLargo), CASE WHEN e.IdReglaDescripcionEstandarizada IS NOT NULL OR
                         e.IdReglaDescripcionEstandarizada <> 245 THEN UPPER(e.DescripcionEstandarizada) ELSE UPPER(BazarAvenida.dbo.CorregirTitulo(e.descrip, RTRIM(M.descripcionmarca), e.id_subfamilia)) END) AS Titulo, 
                         COALESCE (CAST(co.detalle AS varchar(800)), pad.DescripcionAmpliada, E.DescripcionEstandarizada, E.descrip) AS Descripcion, p.pais AS origen, '' AS TextoAleatorio, E.rotacion, 
                         CASE WHEN a.PrecioOferta != 0 THEN 1 ELSE 0 END AS EsOferta, da.EsOutlet, CASE WHEN PrecioPromocional < 1000 THEN 1 WHEN A.PrecioVenta < 1000 THEN 1 ELSE 0 END AS SoloContado, 
                         CASE WHEN pi.thumb IS NOT NULL THEN concat('http://www.megatone.net', pi.thumb) ELSE '' END AS Foto, m.descripcionmarca AS Marca, CASE WHEN e.Id_Marca IS NOT NULL THEN concat('/images/marcas/', e.Id_Marca, 
                         '.png') ELSE '' END AS LogoMarca, da.EsOutlet AS EstadoOutlet, 'A' AS Merckup, '/qr2/' + LEFT(LOWER(E.codigo), 1) + '/' + LOWER(E.codigo) + '.png' AS Qr, 1 AS IdLegales, 1 AS IdLeyendas, NULL AS IdUsusario, 
                         da.IdSucursalUnico, ISNULL(A.Cantidad, 1) AS Muestra, A.FechaImpresion, A.Impreso, f.IdFormato, A.PrecioVenta AS PVenta, A.PrecioPromocional AS PPromocion, A.PrecioOferta AS POferta, atr.atributo1, atr.atributo2, 
                         atr.atributo3, atr.atributo4, A.VigenteDesde, A.VigenteHasta, A.CantidadCuotas, A.PorcentajeDescuento, COALESCE (A.PrecioCuotas, 0) AS PrecioPorCuota, COALESCE (A.Sellado, 0) AS sellado, A.Diferimiento, A.Interes, 
                         CAST(CASE WHEN A.IdModalidadDePago = 2 THEN 0 ELSE 1 END AS bit) AS EsEscalerita, A.Entrega AS ConEntrega, E.id_subfamilia AS IdSubFamilia
FROM            Actualizaciones.Detalles AS A INNER JOIN
                         Actualizaciones.Articulos AS da ON A.IdArticulos = da.Id INNER JOIN
                         BazarAvenida.dbo.Mercade AS E ON da.CodProducto = E.codigo COLLATE SQL_Latin1_General_CP1_CI_AS AND E.baja = 0 LEFT OUTER JOIN
                             (SELECT        Id, cod_merc, cod_pais, borrado, fec_modi
                               FROM            BazarAvenida.dbo.PaisOrig
                               WHERE        (borrado = 0)) AS pg ON E.codigo = pg.cod_merc LEFT OUTER JOIN
                         BazarAvenida.dbo.Paises AS p ON pg.cod_pais = p.codigo LEFT OUTER JOIN
                         BazarAvenida.dbo.ProductosImagenes AS PI ON E.codigo = PI.codigo AND PI.principal = 1 LEFT OUTER JOIN
                         dbo.Familias AS f ON E.id_subfamilia = f.CodFamilia LEFT OUTER JOIN
                         Actualizaciones.AtributosPivoteados AS atr ON da.CodProducto = atr.CodProducto LEFT OUTER JOIN
                         MegatoneWeb.dbo.ProductosActualizadosDepurada AS pad ON E.codigo = pad.CodProducto LEFT OUTER JOIN
                         BazarAvenida.dbo.Marcas AS m ON E.id_marca = m.codigomarca LEFT OUTER JOIN
                         BazarAvenida.dbo.Comenta AS co ON E.codigo = co.codigo
WHERE        (A.Borrado = 0)

GO

