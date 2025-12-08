CREATE TABLE [dbo].[Leyendas] (
    [Id]                INT            IDENTITY (1, 1) NOT NULL,
    [Descripcion]       VARCHAR (1000) NULL,
    [FechaAlta]         DATETIME       CONSTRAINT [DF_Leyendas_FechaAlta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME       CONSTRAINT [DF_Leyendas_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    [Borrado]           BIT            CONSTRAINT [DF_Leyendas_Borrado] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_Leyendas] PRIMARY KEY NONCLUSTERED ([Id] ASC)
);


GO

