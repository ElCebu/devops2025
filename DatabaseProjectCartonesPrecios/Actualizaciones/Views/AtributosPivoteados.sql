
CREATE VIEW [Actualizaciones].[AtributosPivoteados] 
AS
WITH CTE_fuente AS (
	SELECT Mercade_codigo, atr.id, atr.Nombre + ' : ' + val.Nombre AS nombre
	FROM bazarAvenida.dbo.Mercade_Valores mer 
		LEFT JOIN BazarAvenida.dbo.Valores val ON mer.ValorId = val.Id 
		LEFT JOIN BazarAvenida.dbo.Atributos atr ON val.AtributoId = atr.Id
	WHERE atr.id IN (189, 732, 191, 192, 169, 165)
), CTE_datos AS (
	SELECT Mercade_codigo, [189], [732], [191], [192], [169], [165]
	FROM CTE_fuente 
	PIVOT (max(nombre) FOR id IN ([189], [732], [191], [192], [169], [165])) AS pivoteando
)
SELECT 
	Mercade_Codigo AS CodProducto
	,COALESCE ([189], [732], '') atributo1
	,COALESCE ([191], [192], '') AS atributo2
	,COALESCE ([169], '') AS atributo3
	,COALESCE ([165], '') AS atributo4
FROM CTE_datos

GO

