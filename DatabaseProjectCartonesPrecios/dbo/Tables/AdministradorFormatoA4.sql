CREATE TABLE [dbo].[AdministradorFormatoA4] (
    [id]                INT          NOT NULL,
    [Estado]            BIT          CONSTRAINT [DF_AdministradorA4_Estado] DEFAULT (CONVERT([bit],(0))) NOT NULL,
    [MedioPago]         VARCHAR (50) NULL,
    [FechaAlta]         DATETIME     CONSTRAINT [DF_AdministradoA4_FechaAlta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME     CONSTRAINT [DF_AdministradorA4_FechaModificiacion] DEFAULT (getdate()) NOT NULL,
    [Borrado]           BIT          CONSTRAINT [DF_AdministradorA4_borrado] DEFAULT (CONVERT([bit],(0))) NOT NULL,
    CONSTRAINT [PK_BocaAgentes_id] PRIMARY KEY CLUSTERED ([id] ASC)
);


GO

