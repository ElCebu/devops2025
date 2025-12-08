CREATE TABLE [Actualizaciones].[Detalles] (
    [Id]                  INT             IDENTITY (1, 1) NOT NULL,
    [IdArticulos]         INT             NULL,
    [IdModalidadDePago]   TINYINT         NULL,
    [Impreso]             BIT             CONSTRAINT [DF_Detalle_impreso] DEFAULT ((0)) NOT NULL,
    [FechaImpresion]      DATETIME        NULL,
    [PrecioVenta]         DECIMAL (16, 2) NOT NULL,
    [PrecioPromocional]   DECIMAL (16, 2) NULL,
    [VigenteHasta]        DATE            NULL,
    [CantidadCuotas]      TINYINT         NULL,
    [PrecioCuotas]        DECIMAL (16, 2) NULL,
    [IdPlan]              INT             NULL,
    [IdTarjeta]           INT             NULL,
    [IdBanco]             INT             NULL,
    [MontoDescuento]      DECIMAL (16, 2) NULL,
    [PorcentajeDescuento] DECIMAL (5, 2)  NULL,
    [Borrado]             BIT             CONSTRAINT [DF_Detalle_Borrado] DEFAULT ((0)) NOT NULL,
    [FechaAlta]           DATETIME        CONSTRAINT [DF_Detalle_Fechaalta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion]   DATETIME        CONSTRAINT [DF_Detalle_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    [Cantidad]            INT             NULL,
    [PrecioOferta]        DECIMAL (16, 2) NULL,
    [VigenteDesde]        DATE            NULL,
    [Diferimiento]        INT             NULL,
    [Interes]             DECIMAL (12, 6) NULL,
    [Sellado]             DECIMAL (12, 2) NULL,
    [Entrega]             BIT             NULL,
    [Prioridad]           BIT             NULL,
    [PrecioSinImp]        DECIMAL (14, 2) NULL,
    CONSTRAINT [PK__Detalles__3214EC07EF89D239] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK__Detalles__Idart] FOREIGN KEY ([IdArticulos]) REFERENCES [Actualizaciones].[Articulos] ([Id]),
    CONSTRAINT [FK__Detalles__IdMedi] FOREIGN KEY ([IdModalidadDePago]) REFERENCES [Actualizaciones].[ModalidadDePago] ([Id])
);


GO

CREATE NONCLUSTERED INDEX [IDX_Detalles_Borrado]
    ON [Actualizaciones].[Detalles]([Borrado] ASC)
    INCLUDE([Id], [IdArticulos], [IdModalidadDePago], [Impreso], [FechaImpresion], [PrecioVenta], [PrecioPromocional], [VigenteHasta], [CantidadCuotas], [PrecioCuotas], [PorcentajeDescuento], [FechaModificacion], [Cantidad], [PrecioOferta], [VigenteDesde], [Diferimiento], [Interes], [Sellado], [Entrega]);


GO

