CREATE TABLE [dbo].[EtiquetasPorSucursal] (
    [Id]                      INT      IDENTITY (1, 1) NOT NULL,
    [IdSucursalUnico]         INT      NOT NULL,
    [Contado]                 BIT      CONSTRAINT [DF_EtiquetasPorSucursal_Contado] DEFAULT ((0)) NOT NULL,
    [TajetaCreditoSinInteres] BIT      CONSTRAINT [DF_EtiquetasPorSucursal_TajetaCreditoSinInteres] DEFAULT ((0)) NOT NULL,
    [CreditoPropio]           BIT      CONSTRAINT [DF_EtiquetasPorSucursal_CreditoPropio] DEFAULT ((0)) NOT NULL,
    [Borrado]                 BIT      CONSTRAINT [DF_EtiquetasPorSucursal_Borrado] DEFAULT ((0)) NOT NULL,
    [FechaAlta]               DATETIME CONSTRAINT [DF_EtiquetasPorSucursal_FechaAlta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion]       DATETIME CONSTRAINT [DF_EtiquetasPorSucursal_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    [Descuentos]              BIT      NULL,
    CONSTRAINT [PK_EtiquetasPorSucursalId] PRIMARY KEY NONCLUSTERED ([Id] ASC)
);


GO

