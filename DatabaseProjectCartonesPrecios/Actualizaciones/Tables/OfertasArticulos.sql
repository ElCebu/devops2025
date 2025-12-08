CREATE TABLE [Actualizaciones].[OfertasArticulos] (
    [Id]                INT             IDENTITY (1, 1) NOT NULL,
    [IdOferta]          INT             NOT NULL,
    [PrecioPromocional] DECIMAL (12, 2) NULL,
    [PrecioLista]       DECIMAL (12, 2) NULL,
    [cuotas]            BIT             NULL,
    [ValorCuotas]       DECIMAL (12, 2) NULL,
    [Borrado]           BIT             CONSTRAINT [DF_OfertasArticulos_Borrado] DEFAULT ((0)) NOT NULL,
    [FechaAlta]         DATETIME        CONSTRAINT [DF_OfertasArticulos_Fechaalta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME        CONSTRAINT [DF_OfertasArticulos_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    [Impreso]           BIT             CONSTRAINT [DF_OfertasArticulos_Impreso] DEFAULT ((0)) NOT NULL,
    [CodProducto]       VARCHAR (20)    NULL,
    [contado]           BIT             NULL,
    CONSTRAINT [PK__OfertasA__3214EC077DAE1750] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK__OfertaArticulos__IdOferta] FOREIGN KEY ([IdOferta]) REFERENCES [Actualizaciones].[Ofertas] ([Id])
);


GO

