CREATE OR REPLACE PACKAGE kmpProdPesPrx AS
-- =========================================================================
--
-- Copyright (C) 2020 PSI Metals
--
-- PACKAGE:     kmpProdPesPrx
--
-- DESCRIPTION: PostMatProduction configuration for Warehouse and Packing lines
--
-- HISTORY:     MAH 2023-06-15 created
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------
-- =========================================================================
--
-- PROCEDURE:     postMatProd
--
-- DESCRIPTION:   PostMatProduction configuration for Warehouse and Packing lines
--
-- HISTORY:       MAH  2023-06-15 Created
--
-- =========================================================================
  PROCEDURE postMatProd(
  pi_Anlage                  IN     ANLAGE%ROWTYPE
 ,pio_MatInputPrjRec_L       IN OUT NOCOPY gloDefPrj.typMatPrjRec_L
 ,pio_EK                     IN OUT NOCOPY gloDefPrj.typEreigniskontextPrj
 ,pio_TPPar                  IN OUT NOCOPY TypTPPar
 ,pi_MatFehler_L             IN     gloDefPES.typMatFehler_L
 ,pi_Scrap_L                 IN     gloDefPES.typGeom_L
 ,pio_MatOutputPrjRec_L      IN OUT NOCOPY gloDefPrj.typMatPrjRec_L
  );

END kmpProdPesPrx;
