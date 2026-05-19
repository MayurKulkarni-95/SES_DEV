CREATE OR REPLACE PACKAGE entXTechSheetPrx AS
-- ===========================================================================
--
-- Copyright (C) 2024 PSI Metals
--
-- PACKAGE:     entXTechSheetPrx
--
-- DESCRIPTION: Project Specific PPAR API
--
-- HISTORY:     aperez 2024-06-18 generated via VisualCode
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-16 14:23:10 +0530 #$ $Revision: 29193 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

-- ==========================================================================
--
-- FUNCTION:   getOrderRemarks
--
-- DESCRIPTION: Gets the Order remark for a given PO number and a heat grade.
-- If more than one suitable technical sheets are found, we concatenate all the
-- order remarks using '.' as separator.
--
-- HISTORY:     aperez 2024-06-18 generated via VisualCode
--
-- @throws none
--
-- ===========================================================================
FUNCTION getOrderRemarks(
  pi_POID       IN FAU.FA_NR%TYPE,
  pi_heat_grade IN XHEAT.HEATGRADE%TYPE
)
RETURN XTECHSHEETMAINT.ORDERREMARK%TYPE;


-- =========================================================================
--
-- FUNCTION:    getTechSheetDefect
--
-- DESCRIPTION:  Gets the defect in a technical sheet that can be associated to 
-- the MAT in the input parameter.
--
-- @param     pi_MatPrjRec MAT container.
--
-- @return    defect code if any found. Else, null.
--
-- @throws    none
--
-- HISTORY:      calvarez   16.11.2023 created
--
--==========================================================================
FUNCTION getTechSheetDefect(
  pi_MatPrjRec     IN   gloDefPrj.TypMatprjRec) 
RETURN MATFEHLER.FEHLERTYP%TYPE;

-- ===========================================================================
END entXTechSheetPrx;