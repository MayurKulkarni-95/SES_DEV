create or replace PACKAGE kmpProdFlowPESPrx AS
-- ===========================================================================
-- Copyright (C) 2008 PSI BT
--
-- PACKAGE:      kmpProdFlowPESPrx
--
-- DESCRIPTION:  Project specific production flow between Level 2 and Level 3
----
-- HISTORY:      Calvarez 11-20-2023 created
--
--
-- ===========================================================================
--
-- Global constants
-- ----------------
--
--
-- Global types
-- ------------
--
-- Global variables
-- ----------------
--
-- =========================================================================
--
-- PROCEDURE:    altaBobinaCreation
--
-- DESCRIPTION:  Handler called procedure for executing alta bobina logic
--              on a new created coil
--
-- PRECONDITION: Glo_HandlerList entry for handlertype 'postMatAction' and
--               contextname 'MatActionPES' is defined to call this procedure
--               MatActionCtx.Action = MatCreation
--
-- HISTORY:     calvarez 2024-05-15 created
--
-- =========================================================================
PROCEDURE altaBobinaCreation (
  pi_Anlage                  IN            ANLAGE%ROWTYPE
 ,pio_MatInputPrjRec_L       IN OUT NOCOPY gloDefPrj.typMatPrjRec_L
 ,pio_EK                     IN OUT NOCOPY gloDefPrj.typEreigniskontextPrj
 ,pio_TPPar                  IN OUT NOCOPY TypTPPar
 ,pi_MatFehler_L             IN            gloDefPES.typMatFehler_L
 ,pi_Scrap_L                 IN            gloDefPES.typGeom_L
 ,pio_MatOutputPrjRec_L      IN OUT NOCOPY gloDefPrj.typMatPrjRec_L
);

-- =========================================================================
--
-- PROCEDURE:    addMatRemark
--
-- DESCRIPTION:  Adds a remark to a material.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      calvarez   06.11.2023 created
--
--==========================================================================
PROCEDURE addMatRemark(
  pi_matId        IN        MAT.ME_ID%TYPE,
  pi_remark       IN        GLO_Attachment.AttText%TYPE
);

-- =========================================================================
--
-- PROCEDURE:    calculateResidualLevel
--
-- DESCRIPTION:  calculates residual level related to the coil and stores it as a MATCHAR
--
--
-- HISTORY:     calvarez 2024-05-15 created
--
--==========================================================================
PROCEDURE calculateResidualLevel(
  pio_MatPrjRec    IN OUT   gloDefPrj.typMatPrjRec
);

-- ===========================================================================
--
-- PROCEDURE:    autoBookProgrammedRework
--
-- DESCRIPTION : Auto book programmed rework on the pickling line
--
-- =========================================================================
PROCEDURE autoBookProgrammedRework
(
  pio_MatPrjRec        IN OUT gloDefPrj.typMatPrjRec
 ,pi_EK                IN     gloDefPrj.typEreigniskontextPrj
);
-- ===========================================================================
--
-- PROCEDURE:    autoBookProduction
--
-- DESCRIPTION : If repairing has just been completed at Basauri and the next operation
--               is pickling at Basauri then automatically complete the pickling step.
--
-- =========================================================================
PROCEDURE autoBookProduction
(
  pio_MatPrjRec        IN OUT gloDefPrj.typMatPrjRec
 ,pio_PParCatMask      IN OUT gloDefPPAR.typPParCategoryMask
 ,pio_PParRefMask      IN OUT gloDefPPAR.typPParReferenceMask
 ,pio_TPPar            IN OUT TypTPPar
 ,pi_FA_NR             IN     FAG.FA_NR%TYPE
 ,pi_AG_ID             IN     FAG.AG_ID%TYPE
 ,pio_EK               IN OUT gloDefPrj.typEreigniskontextPrj
);

END kmpProdFlowPESPrx;