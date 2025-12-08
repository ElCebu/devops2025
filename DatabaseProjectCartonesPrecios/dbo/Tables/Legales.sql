CREATE TABLE [dbo].[Legales] (
    [Id]                INT            IDENTITY (1, 1) NOT NULL,
    [Descripcion]       VARCHAR (1000) NULL,
    [FechaAlta]         DATETIME       CONSTRAINT [DF_Legales_FechaAlta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME       CONSTRAINT [DF_Legales_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    [Borrado]           BIT            CONSTRAINT [DF_Legales_Borrado] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_Legales] PRIMARY KEY NONCLUSTERED ([Id] ASC)
);


GO

