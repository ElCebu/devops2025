CREATE TABLE [Actualizaciones].[Detalles020525] (
    [Id]                  INT             IDENTITY (1, 1) NOT NULL,
    [IdArticulos]         INT             NULL,
    [IdModalidadDePago]   TINYINT         NULL,
    [Impreso]             BIT             NOT NULL,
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
    [Borrado]             BIT             NOT NULL,
    [FechaAlta]           DATETIME        NOT NULL,
    [FechaModificacion]   DATETIME        NOT NULL,
    [Cantidad]            INT             NULL,
    [PrecioOferta]        DECIMAL (16, 2) NULL,
    [VigenteDesde]        DATE            NULL,
    [Diferimiento]        INT             NULL,
    [Interes]             DECIMAL (12, 6) NULL,
    [Sellado]             DECIMAL (12, 2) NULL,
    [Entrega]             BIT             NULL,
    [Prioridad]           BIT             NULL,
    [PrecioSinImp]        DECIMAL (14, 2) NULL
);


GO

