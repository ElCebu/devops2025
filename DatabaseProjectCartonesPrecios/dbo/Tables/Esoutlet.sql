CREATE TABLE [dbo].[Esoutlet] (
    [Codigo]            CHAR (1)       NOT NULL,
    [Descripcion]       CHAR (30)      NOT NULL,
    [DescuentoContado]  DECIMAL (5, 2) NOT NULL,
    [DescuentoCredito]  DECIMAL (5, 2) NOT NULL,
    [FechaModificacion] DATETIME       NOT NULL,
    [Borrado]           BIT            NOT NULL,
    [MinContado]        DECIMAL (5, 2) NOT NULL,
    [MinCredito]        DECIMAL (5, 2) NOT NULL
);


GO

