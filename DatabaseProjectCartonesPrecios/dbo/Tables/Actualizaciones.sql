CREATE TABLE [dbo].[Actualizaciones] (
    [CodProducto]     VARCHAR (10)    NULL,
    [Impreso]         BIT             NULL,
    [Fecha]           DATETIME        NULL,
    [PVenta]          DECIMAL (14, 2) NOT NULL,
    [PPromocion]      DECIMAL (14, 2) NOT NULL,
    [POferta]         DECIMAL (14, 2) NOT NULL,
    [Discontinuo]     INT             NULL,
    [Nuevo]           BIT             DEFAULT ((0)) NULL,
    [IdSucursalUnico] INT             NOT NULL,
    [CodFamilia]      INT             NULL,
    [UpdateTimeStamp] DATETIME        NULL,
    [Id]              INT             IDENTITY (1, 1) NOT NULL,
    [PCosto]          DECIMAL (14, 2) NOT NULL,
    [EsOutlet]        BIT             CONSTRAINT [DF_Actualizaciones_EsOutlet] DEFAULT ((0)) NOT NULL,
    [FechaImpreso]    DATETIME        NULL,
    [Cantidad]        INT             NULL,
    CONSTRAINT [PK_Actualizaciones] PRIMARY KEY NONCLUSTERED ([Id] ASC),
    CONSTRAINT [FK_Actualizaciones_Familias] FOREIGN KEY ([CodFamilia]) REFERENCES [dbo].[Familias] ([CodFamilia])
);


GO

CREATE NONCLUSTERED INDEX [IX_Actualizaciones_codproducto_impreso_idsucursalunico]
    ON [dbo].[Actualizaciones]([CodProducto] ASC, [Impreso] ASC, [IdSucursalUnico] ASC);


GO

