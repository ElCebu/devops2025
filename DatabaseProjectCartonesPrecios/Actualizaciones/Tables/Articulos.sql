CREATE TABLE [Actualizaciones].[Articulos] (
    [Id]              INT          IDENTITY (1, 1) NOT NULL,
    [CodProducto]     VARCHAR (10) NULL,
    [IdSucursalUnico] INT          NULL,
    [EsOutlet]        BIT          NULL,
    CONSTRAINT [PK_Actualizaciones_Articulos] PRIMARY KEY CLUSTERED ([Id] ASC)
);


GO

CREATE NONCLUSTERED INDEX [IDX_Articulos_CodProducto]
    ON [Actualizaciones].[Articulos]([CodProducto] ASC)
    INCLUDE([Id], [IdSucursalUnico], [EsOutlet]);


GO

CREATE UNIQUE NONCLUSTERED INDEX [IX_Actualizaciones_Articulos]
    ON [Actualizaciones].[Articulos]([CodProducto] ASC, [IdSucursalUnico] ASC, [EsOutlet] ASC);


GO

