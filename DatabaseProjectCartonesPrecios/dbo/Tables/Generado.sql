CREATE TABLE [dbo].[Generado] (
    [IdReporte]       INT          IDENTITY (1, 1) NOT NULL,
    [NombreReporte]   VARCHAR (50) NULL,
    [NombreArchivo]   VARCHAR (50) NULL,
    [CodSucursal]     INT          NULL,
    [Fecha]           DATETIME     NULL,
    [IdUsuario]       INT          NULL,
    [IdSucursalUnico] INT          NOT NULL,
    CONSTRAINT [PK_Precios_Generados] PRIMARY KEY CLUSTERED ([IdReporte] ASC)
);


GO

