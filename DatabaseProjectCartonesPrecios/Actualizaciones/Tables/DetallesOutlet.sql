CREATE TABLE [Actualizaciones].[DetallesOutlet] (
    [Id]                  INT             IDENTITY (1, 1) NOT NULL,
    [IdArticulos]         INT             NULL,
    [IdModalidadDePago]   TINYINT         NULL,
    [Impreso]             BIT             CONSTRAINT [DF_Detalleo_impreso] DEFAULT ((0)) NOT NULL,
    [FechaImpresion]      DATETIME        NULL,
    [PrecioVenta]         DECIMAL (16, 2) NOT NULL,
    [PrecioOutlet]        DECIMAL (16, 2) NOT NULL,
    [PrecioPromocional]   DECIMAL (16, 2) NULL,
    [VigenteHasta]        DATE            NULL,
    [CantidadCuotas]      TINYINT         NULL,
    [PrecioCuotas]        DECIMAL (16, 2) NULL,
    [IdPlan]              INT             NULL,
    [IdTarjeta]           INT             NULL,
    [IdBanco]             INT             NULL,
    [MontoDescuento]      DECIMAL (16, 2) NULL,
    [PorcentajeDescuento] DECIMAL (5, 2)  NULL,
    [Borrado]             BIT             CONSTRAINT [DF_Detalleo_Borrado] DEFAULT ((0)) NOT NULL,
    [FechaAlta]           DATETIME        CONSTRAINT [DF_Detalleo_Fechaalta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion]   DATETIME        CONSTRAINT [DF_Detalleo_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    [Cantidad]            INT             NULL,
    [PrecioOferta]        DECIMAL (16, 2) NULL,
    [VigenteDesde]        DATE            NULL,
    [Diferimiento]        INT             NULL,
    [Interes]             DECIMAL (12, 6) NULL,
    [Sellado]             DECIMAL (12, 2) NULL,
    [Entrega]             BIT             NULL,
    [Prioridad]           BIT             NULL,
    [PrecioSinImp]        DECIMAL (14, 2) NULL,
    [CategoriaOutlet]     CHAR (1)        NULL,
    CONSTRAINT [PK__Detalles__DetallesOutelet] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK__Detalleso__Idart] FOREIGN KEY ([IdArticulos]) REFERENCES [Actualizaciones].[Articulos] ([Id]),
    CONSTRAINT [FK__Detalleso__IdMedi] FOREIGN KEY ([IdModalidadDePago]) REFERENCES [Actualizaciones].[ModalidadDePago] ([Id])
);


GO

