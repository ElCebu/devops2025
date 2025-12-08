CREATE TABLE [Actualizaciones].[Ofertas] (
    [Id]                INT           IDENTITY (1, 1) NOT NULL,
    [Nombre]            VARCHAR (60)  NULL,
    [FechaDesde]        DATETIME      NOT NULL,
    [FechaHasta]        DATETIME      NOT NULL,
    [Borrado]           BIT           CONSTRAINT [DF_Ofertas_Borrado] DEFAULT ((0)) NOT NULL,
    [FechaAlta]         DATETIME      CONSTRAINT [DF_Ofertas_Fechaalta] DEFAULT (getdate()) NOT NULL,
    [FechaModificacion] DATETIME      CONSTRAINT [DF_Ofertas_FechaModificacion] DEFAULT (getdate()) NOT NULL,
    [Observaciones]     VARCHAR (100) NULL,
    [Borrador]          BIT           CONSTRAINT [DF__Ofertas__Borrado__6B79F03D] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK__Ofertas__3214EC07FC751053] PRIMARY KEY CLUSTERED ([Id] ASC)
);


GO

