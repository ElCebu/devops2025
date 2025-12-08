CREATE TABLE [Actualizaciones].[ModalidadDePago] (
    [Id]                TINYINT      IDENTITY (1, 1) NOT NULL,
    [Nombre]            VARCHAR (20) NULL,
    [Borrado]           BIT          CONSTRAINT [DF_ModalidadDePago_Borrado] DEFAULT ((0)) NOT NULL,
    [FechaAlta]         DATETIME     CONSTRAINT [DF_ModalidadDePago_FechaAlta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME     CONSTRAINT [DF_ModalidadDePago_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    [Prioridad]         TINYINT      NULL,
    CONSTRAINT [PK_Actualizaciones_ModalidadDePago] PRIMARY KEY CLUSTERED ([Id] ASC)
);


GO

