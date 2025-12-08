CREATE TABLE [dbo].[Impresion0210] (
    [IdUsuario]         INT             NOT NULL,
    [CodProducto]       VARCHAR (10)    NOT NULL,
    [Fecha]             DATETIME        CONSTRAINT [DF_Precios_Impresion_Fecha] DEFAULT (getdate()) NULL,
    [Titulo]            VARCHAR (150)   NULL,
    [Descripcion]       VARCHAR (500)   NULL,
    [Origen]            VARCHAR (50)    NULL,
    [CantidadCuotas]    INT             NULL,
    [TextoAleatorio]    VARCHAR (150)   NULL,
    [NivelDiscontinuo]  INT             NULL,
    [EsOferta]          BIT             NULL,
    [EsOutlet]          BIT             NULL,
    [SoloContado]       BIT             NULL,
    [SoloCuotas]        BIT             NULL,
    [Foto]              VARCHAR (200)   NULL,
    [Marca]             VARCHAR (200)   NULL,
    [EsOfertaCatalogo]  BIT             NULL,
    [EstadoOutlet]      VARCHAR (1)     NULL,
    [Cft]               DECIMAL (10, 2) NULL,
    [Tea]               DECIMAL (10, 2) NULL,
    [TextoPagoDiferido] VARCHAR (200)   NULL,
    [Merckup]           VARCHAR (50)    NULL,
    [QR]                VARCHAR (200)   NULL,
    [IdSucursalUnico]   INT             NOT NULL,
    [IdLegales]         INT             NOT NULL,
    [IdLeyendas]        INT             NOT NULL,
    [IdFormato]         INT             NOT NULL,
    CONSTRAINT [FK_Impresion_Formatos] FOREIGN KEY ([IdFormato]) REFERENCES [dbo].[Formatos] ([IdFormato]),
    CONSTRAINT [FK_Impresion_Legales] FOREIGN KEY ([IdLegales]) REFERENCES [dbo].[Legales] ([Id]),
    CONSTRAINT [FK_Impresion_Leyendas] FOREIGN KEY ([IdLeyendas]) REFERENCES [dbo].[Leyendas] ([Id])
);


GO

