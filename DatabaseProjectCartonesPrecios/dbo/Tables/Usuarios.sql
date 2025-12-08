CREATE TABLE [dbo].[Usuarios] (
    [IdUsuario]               INT             IDENTITY (1, 1) NOT NULL,
    [Usr]                     VARCHAR (50)    NULL,
    [Psw]                     VARCHAR (50)    NULL,
    [IdSucursal]              INT             NULL,
    [FechaUltLogin]           DATETIME        NULL,
    [FechaUltActualizacion]   DATETIME        NULL,
    [Habilitado]              BIT             NULL,
    [Depositos]               VARCHAR (250)   NULL,
    [FechaUltImpresion]       DATETIME        NULL,
    [ImpA4]                   BIT             NULL,
    [ImpX16]                  BIT             NULL,
    [ImpX4]                   BIT             NULL,
    [ImpX2]                   BIT             NULL,
    [ImpCelulares]            BIT             NULL,
    [FechaAntActualizacion]   DATETIME        NULL,
    [DepositosOutlet]         VARCHAR (250)   NULL,
    [ActualizarTarde]         BIT             NULL,
    [NumeroPlan]              INT             NULL,
    [PlanMoto]                INT             NULL,
    [MargenSuperiorCodBarras] DECIMAL (10, 2) NULL,
    [IdSucursalUnico]         INT             NULL,
    CONSTRAINT [PK_Precios_Usuarios] PRIMARY KEY CLUSTERED ([IdUsuario] ASC)
);


GO

