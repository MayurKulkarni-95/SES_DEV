CREATE OR REPLACE PACKAGE dlgQDViewInterfacePrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     dlgQDViewInterfacePrx
--
-- DESCRIPTION: dlgQDViewInterfacePrx.
--
-- HISTORY:     zliu 2023-12-29 created
--
-- last update $Author: carlos $ $Date:: 2024-02-29 17:04:41 +0530 #$ $Revision: 3228 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------
  vgXQD_RESULT_VDold        XQD_RESULT_VD%ROWTYPE;
  vgXQD_RESULT_VDnew        XQD_RESULT_VD%ROWTYPE;
  vgXQD_DEFECT_VDold        XQD_DEFECT_VD%ROWTYPE;
  vgXQD_DEFECT_VDnew        XQD_DEFECT_VD%ROWTYPE;
  vgXQD_DIMENSION_VDold     XQD_DIMENSION_VD%ROWTYPE;
  vgXQD_DIMENSION_VDnew     XQD_DIMENSION_VD%ROWTYPE;
  vgXQD_OTHERDATA_VDold     XQD_OTHERDATA_VD%ROWTYPE;
  vgXQD_OTHERDATA_VDnew     XQD_OTHERDATA_VD%ROWTYPE;
  vgXQD_REWORK_VDold        XQD_REWORK_VD%ROWTYPE;
  vgXQD_REWORK_VDnew        XQD_REWORK_VD%ROWTYPE;
  vgPKs                     VARCHAR2(1000 CHAR);
-- ===========================================================================
--
-- PROCEDURE:   storeViews
--
-- DESCRIPTION: store views.
--
-- HISTORY:     zliu 2023-12-29 created
--
-- @param pi_DlGtoAttr       all attributes of dialog GTO object to DDSystem/ObjName
--
-- @throws none
--
-- ===========================================================================
PROCEDURE storeViews (
  pi_DlgGtoAttr      IN             typtQDGtoAttrPrx
);

-- ===========================================================================
--
-- PROCEDURE:   reworkSimulate
--
-- DESCRIPTION: rework simulate for material.
--
-- HISTORY:     usr 2024-01-05 created
--
-- @param pi_ME_ID   Material to do simulation
-- @param po_Char_L  simulation result
--
-- @throws none
--
-- ===========================================================================
PROCEDURE reworkSimulate (
  pi_ME_ID          IN      MAT.ME_ID%TYPE
 ,pi_Trim           IN      NUMBER
 ,pi_CutHead        IN      NUMBER
 ,pi_CutCenter      IN      NUMBER
 ,pi_CutTail        IN      NUMBER
 ,pi_CenterOffset   IN      NUMBER
 ,po_Char_L         OUT  NOCOPY TypTGenericChar
);
-- ===========================================================================
END dlgQDViewInterfacePrx;