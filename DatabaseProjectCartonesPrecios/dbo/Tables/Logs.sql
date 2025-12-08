CREATE TABLE [dbo].[Logs] (
    [IdLog]   INT            IDENTITY (1, 1) NOT NULL,
    [Tipo]    VARCHAR (50)   NULL,
    [Fecha]   DATETIME       NULL,
    [Mensaje] VARCHAR (5000) NULL,
    CONSTRAINT [PK_Precios_Logs] PRIMARY KEY CLUSTERED ([IdLog] ASC)
);


GO

