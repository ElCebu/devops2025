

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE FUNCTION [dbo].[f_CartonesIndividuales]
(	
	-- Add the parameters for the function here
	@Codigo varchar(1000),
	@IdsucursalUnico int,
	@IdmodalidadDePago int 
)
RETURNS TABLE 
AS
RETURN 
(
SELECT  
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
    A.PrecioPromocional AS PPromocion, 
    A.PrecioOferta AS POferta, 
    atr.atributo1, atr.atributo2, atr.atributo3, atr.atributo4, 
    A.VigenteDesde, A.VigenteHasta, 
     A.CantidadCuotas , 
    A.PorcentajeDescuento, 
    COALESCE(A.PrecioCuotas, 0) AS PrecioPorCuota, 
    COALESCE(A.Sellado, 0) AS sellado, 
    A.Diferimiento, 
    A.Interes, 
    IIF(A.IdModalidadDePago = 2, 0, 1) AS EsEscalerita, 
    A.Entrega AS ConEntrega, 
    E.id_subfamilia AS IdSubFamilia,
	a.Prioridad,
	a.PrecioSinImp
FROM Actualizaciones.Detalles AS A 
INNER JOIN Actualizaciones.Articulos AS da 
    ON A.IdArticulos = da.Id 
	    INNER JOIN (
        SELECT DISTINCT LTRIM(RTRIM(value)) AS Codigo
        FROM STRING_SPLIT(@Codigo, ',')
        WHERE LTRIM(RTRIM(value)) <> ''
    ) AS c
        ON da.CodProducto = c.Codigo
INNER JOIN BazarAvenida.dbo.Mercade AS E 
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
LEFT JOIN BazarAvenida.dbo.ProductosImagenes AS PI 
    ON E.codigo = PI.codigo 
    AND PI.principal = 1 
LEFT JOIN dbo.Familias AS f 
    ON E.id_subfamilia = f.CodFamilia 
LEFT JOIN Actualizaciones.AtributosPivoteados AS atr 
    ON da.CodProducto = atr.CodProducto 
LEFT JOIN MegatoneWeb.dbo.ProductosActualizadosDepurada AS pad 
    ON E.codigo = pad.CodProducto 
LEFT JOIN BazarAvenida.dbo.Marcas AS m 
    ON E.id_marca = m.codigomarca 
LEFT JOIN BazarAvenida.dbo.Comenta AS co 
    ON E.codigo = co.codigo

WHERE A.Borrado = 0 and   da.IdSucursalUnico=@IdsucursalUnico and A.IdModalidadDePago=@IdmodalidadDePago
)

GO

