CREATE TABLE [dbo].[Rangos] (
    [id]                INT             IDENTITY (1, 1) NOT NULL,
    [Desde]             DECIMAL (12, 2) NOT NULL,
    [Hasta]             DECIMAL (12, 2) NOT NULL,
    [Plan]              INT             NOT NULL,
    [FechaAlta]         DATETIME        CONSTRAINT [DF_Rangos_FechaAlta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME        CONSTRAINT [DF_Rangos_FechaModificiacion] DEFAULT (getdate()) NOT NULL,
    [Borrado]           BIT             CONSTRAINT [DF_Rangos_borrado] DEFAULT (CONVERT([bit],(0))) NOT NULL,
    CONSTRAINT [PK_Rangos_id] PRIMARY KEY CLUSTERED ([id] ASC)
);


GO

