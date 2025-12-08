CREATE TABLE [Actualizaciones].[EtiquetasAuditoria] (
    [Id]                INT      IDENTITY (1, 1) NOT NULL,
    [IdArticulos]       INT      NULL,
    [Impreso]           BIT      CONSTRAINT [DF_EtiquetasAuditoria_impreso] DEFAULT ((0)) NOT NULL,
    [FechaImpresion]    DATETIME NULL,
    [Cantidad]          INT      NULL,
    [Borrado]           BIT      CONSTRAINT [DF_EtiquetasAuditoria_Borrado] DEFAULT ((0)) NOT NULL,
    [FechaAlta]         DATETIME CONSTRAINT [DF_EtiquetasAuditoria_Fechaalta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME CONSTRAINT [DF_EtiquetasAuditoria_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    CONSTRAINT [PK__EtiquetasAuditoria_Id] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK__EtiquetasAuditoria__Idart] FOREIGN KEY ([IdArticulos]) REFERENCES [Actualizaciones].[Articulos] ([Id])
);


GO

