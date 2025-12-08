CREATE TABLE [Actualizaciones].[RelacionMedioDePagoPlanes] (
    [IdMedioDePago]     TINYINT  NOT NULL,
    [IdPlan]            INT      NOT NULL,
    [Borrado]           BIT      CONSTRAINT [DF_RelacionMedioDePagoPlanes_Borrado] DEFAULT ((0)) NOT NULL,
    [FechaAlta]         DATETIME CONSTRAINT [DF_RelacionMedioDePagoPlanes_Fechaalta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME CONSTRAINT [DF_RelacionMedioDePagoPlanes_FechaaModificacion] DEFAULT (getdate()) NOT NULL,
    PRIMARY KEY CLUSTERED ([IdMedioDePago] ASC, [IdPlan] ASC),
    FOREIGN KEY ([IdMedioDePago]) REFERENCES [Actualizaciones].[ModalidadDePago] ([Id])
);


GO

