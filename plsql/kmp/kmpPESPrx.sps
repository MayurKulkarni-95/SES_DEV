CREATE OR REPLACE PACKAGE kmpPESPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpPESPrx
--
-- DESCRIPTION: General purpose PES functionalities
--
-- HISTORY:     adi 2023-09-24 created
--
-- last update $Author: adixit $ $Date:: 2023-10-13 00:12:26 +0530 #$ $Revision: 1182 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

-- ===========================================================================
--
-- PROCEDURE:   postBookProduction
--
-- DESCRIPTION:  after production at a PO step
--               called via GLO_HANDLERLIST
--
-- HISTORY:      adi 2023-08-24 created
--
-- ===========================================================================
PROCEDURE postBookProduction (
  pi_Anlage                  IN            ANLAGE%ROWTYPE
 ,pio_MatInputPrjRec_L       IN OUT NOCOPY gloDefPrj.typMatPrjRec_L
 ,pio_EK                     IN OUT NOCOPY gloDefPrj.typEreigniskontextPrj
 ,pio_TPPar                  IN OUT NOCOPY TypTPPar
 ,pi_MatFehler_L             IN            gloDefPES.typMatFehler_L
 ,pi_Scrap_L                 IN            gloDefPES.typGeom_L
 ,pio_MatOutputPrjRec_L      IN OUT NOCOPY gloDefPrj.typMatPrjRec_L
);
-- ===========================================================================
END kmpPESPrx;