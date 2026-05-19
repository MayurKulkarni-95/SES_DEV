CREATE OR REPLACE PACKAGE tstQD4ReworkPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstQD4ReworkPrx
--
-- DESCRIPTION: quality decision for semi-finished and finished products
--
-- HISTORY:     zliu 2023-11-17 created
--
-- last update $Author: zhili $ $Date:: 2024-03-01 15:51:24 +0530 #$ $Revision: 3240 $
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
-- PROCEDURE:   tstFQD
--
-- DESCRIPTION: Test quality decision for FQD
--
-- ============================================================================
PROCEDURE tstFQD;

-- ============================================================================
--
-- PROCEDURE:   tstPQD
--
-- DESCRIPTION: Test quality decision for PQD
--
-- ============================================================================
PROCEDURE tstPQD;

-- ============================================================================
--
-- PROCEDURE:   L_reworkProduction
--
-- DESCRIPTION: Test rework production
--
-- ============================================================================ 
 PROCEDURE L_reworkProduction (
   pi_Mat        IN      MAT%ROWTYPE
 );
-- ===========================================================================
END tstQD4ReworkPrx;