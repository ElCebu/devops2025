CREATE TABLE [Actualizaciones].[OfertasSucursal] (
    [Id]                INT      IDENTITY (1, 1) NOT NULL,
    [IdOferta]          INT      NOT NULL,
    [IdSucursalunico]   INT      NOT NULL,
    [Borrado]           BIT      CONSTRAINT [DF_Ofertassu_Borrado] DEFAULT ((0)) NOT NULL,
    [FechaAlta]         DATETIME CONSTRAINT [DF_Ofertassu_Fechaalta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME CONSTRAINT [DF_OfertasSucursal_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    CONSTRAINT [PK__OfertasS__3214EC07FDE631CF] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK__Oferta__IdOferta] FOREIGN KEY ([IdOferta]) REFERENCES [Actualizaciones].[Ofertas] ([Id])
);


GO

