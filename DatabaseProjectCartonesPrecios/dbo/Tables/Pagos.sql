CREATE TABLE [dbo].[Pagos] (
    [IdPago]      INT          IDENTITY (1, 1) NOT NULL,
    [Descripcion] VARCHAR (50) NULL,
    CONSTRAINT [PK_Pagos] PRIMARY KEY NONCLUSTERED ([IdPago] ASC)
);


GO

