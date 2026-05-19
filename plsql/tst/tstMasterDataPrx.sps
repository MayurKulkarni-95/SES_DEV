CREATE OR REPLACE PACKAGE tstMasterDataPrx AS
--%suite
--%suitepath(tstCommon)
--%rollback(auto)
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstMasterDataPrx
--
-- DESCRIPTION: Master Data related tests 
--
-- HISTORY:     mahmed 2023-06-20 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-21 13:57:08 +0530 #$ $Revision: 269 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

-- ============================================================================
--
--  NAME:        tstProductionArea
--
--  DESCRIPTION: Test for Area
--
---- ============================================================================
-- %test
PROCEDURE tstProductionArea;
-- ============================================================================
--
--  NAME:        tstProductionLineTypes
--
--  DESCRIPTION: Test for Line Type
--
---- ============================================================================
-- %test
PROCEDURE tstProductionLineTypes;
-- ============================================================================
--
--  NAME:        tstProductionLine
--
--  DESCRIPTION: Test for Lines
--
---- ============================================================================
-- %test
PROCEDURE tstProductionLine;

-- ============================================================================
--
--  NAME:        tstPOStep
--
--  DESCRIPTION: Test for PO Steps
--
---- ============================================================================
-- %test
PROCEDURE tstPOStep;
-- ============================================================================
END tstMasterDataPrx;
