CREATE TABLE [dbo].[Formatos] (
    [IdFormato]   INT          NOT NULL,
    [Descripcion] VARCHAR (50) NULL,
    [Baja]        BIT          CONSTRAINT [DF_Precios_Formatos_Baja] DEFAULT ((0)) NULL,
    CONSTRAINT [PK_Precios_Formatos] PRIMARY KEY CLUSTERED ([IdFormato] ASC)
);


GO

