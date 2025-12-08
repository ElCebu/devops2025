CREATE TABLE [dbo].[Catalogo] (
    [CodProducto]     VARCHAR (10)    NOT NULL,
    [NroPlan]         INT             NOT NULL,
    [CFT]             DECIMAL (12, 2) NOT NULL,
    [TEA]             DECIMAL (12, 2) NOT NULL,
    [FechaDesde]      DATETIME        NOT NULL,
    [FechaHasta]      DATETIME        NOT NULL,
    [LeyendaPago]     VARCHAR (50)    NOT NULL,
    [IdSucursalUnico] INT             CONSTRAINT [DF_Catalogo_Sucursal] DEFAULT ((0)) NOT NULL
);


GO

