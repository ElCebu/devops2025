CREATE TABLE [Actualizaciones].[ArticulosPlanesTarjetas] (
    [Id]          INT IDENTITY (1, 1) NOT NULL,
    [IdArticulos] INT NOT NULL,
    [IdPLan]      INT NOT NULL,
    [IdTarjeta]   INT NULL,
    [IdBanco]     INT NULL,
    CONSTRAINT [PK__Detalles__ArticulosPlanesTarjetas] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK__ArticulosPlanesTarjetas__Idart] FOREIGN KEY ([IdArticulos]) REFERENCES [Actualizaciones].[Articulos] ([Id])
);


GO

