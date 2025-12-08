CREATE TABLE [dbo].[Familias] (
    [CodFamilia]      INT             NOT NULL,
    [Descripcion]     VARCHAR (255)   NULL,
    [IdFormato]       INT             CONSTRAINT [DF_Familias_Formato] DEFAULT ((1)) NOT NULL,
    [IdPago]          INT             NULL,
    [Costo_Envio]     DECIMAL (10, 2) NULL,
    [CostoEnvioOcasa] DECIMAL (10, 2) NULL,
    [Baja]            BIT             CONSTRAINT [DF_Familias_Baja] DEFAULT ((0)) NOT NULL,
    [FechaBaja]       DATETIME        CONSTRAINT [DF_Familias_FechaBaja] DEFAULT (getdate()) NOT NULL,
    CONSTRAINT [PK_Famimias] PRIMARY KEY NONCLUSTERED ([CodFamilia] ASC),
    CONSTRAINT [FK_Familias_Formatos] FOREIGN KEY ([IdFormato]) REFERENCES [dbo].[Formatos] ([IdFormato]),
    CONSTRAINT [FK_Familias_Pagos] FOREIGN KEY ([IdPago]) REFERENCES [dbo].[Pagos] ([IdPago])
);


GO

