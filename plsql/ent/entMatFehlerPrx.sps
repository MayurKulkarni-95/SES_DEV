CREATE OR REPLACE PACKAGE entMatFehlerPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     entMatFehlerPrx
--
-- DESCRIPTION: 
--
-- HISTORY:     MAH 2023-06-08 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-30 19:45:18 +0530 #$ $Revision: 372 $
--
-- ===========================================================================

-- global constants
-- ----------------
DEFECTTYPE_INVALIDCOMMERCIALWEIGHT  CONSTANT MATFEHLER.FEHLERTYP%type := 'CommercialWeight';
-- global types
-- ------------

-- global variables
-- ----------------

-- ===========================================================================
--
-- PROCEDURE:    settleDefect
--
-- DESCRIPTION:  Settle Material Defect
--
-- ===========================================================================
PROCEDURE settleDefect (
  pio_MatPrjRec      IN OUT  gloDefPrj.TypMatprjRec,
  pi_DefectType      IN      MATFEHLER.FEHLERTYP%TYPE,
  pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- PROCEDURE:    createDefect
--
-- DESCRIPTION:  Create Material Defect
--
-- ===========================================================================
PROCEDURE createDefect(
  pio_MatPrjRec       IN OUT gloDefPrj.typMatPrjRec,
  pio_ECtx            IN OUT gloDefPrj.typEreigniskontextPrj,
  pi_DefectType       IN     MATFEHLER.FEHLERTYP%TYPE,
  pi_DefectOriginator IN     MATFEHLER.FEHLERVERURSACHER%TYPE := NULL,
  pi_DefectSide       IN     MATFEHLER.DEFECT_SIDE%TYPE       := NULL,
  pi_LayerNo          IN     MATFEHLER.LAYERNO%TYPE           := NULL,
  pi_BlockMode        IN     MATFEHLER.BLOCKMODE%TYPE         := gloDefQM.BLOCKMODE_NONE,
  pi_BlockAgTyp       IN     MATFEHLER.BLOCKAGTYP%TYPE        := NULL,
  pi_xFrom            IN     MATFEHLER.XPOSVON%TYPE           := NULL,
  pi_xTo              IN     MATFEHLER.XPOSBIS%TYPE           := NULL,
  pi_yFrom            IN     MATFEHLER.YPOSVON%TYPE           := NULL,
  pi_yTo              IN     MATFEHLER.YPOSBIS%TYPE           := NULL
);

-- ===========================================================================
--
-- PROCEDURE:    hasDefectOfType
--
-- DESCRIPTION:  Checks if a material has an active defect of a given defect type.
--
-- ===========================================================================
FUNCTION hasDefectOfType (
  pi_Me_Id IN MAT.Me_Id%TYPE
 ,pi_DefectType IN  VLFehlerTyp.FehlerTyp%TYPE := NULL
) RETURN BOOLEAN;

END entMatFehlerPrx;


