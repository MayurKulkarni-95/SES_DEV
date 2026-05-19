CREATE OR REPLACE PACKAGE tstQualityDecisionPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstQualityDecisionPrx
--
-- DESCRIPTION: quality decision for semi-finished and finished products
--
-- HISTORY:     zliu 2023-11-17 created
--
-- last update $Author: carlos $ $Date:: 2024-03-01 13:26:09 +0530 #$ $Revision: 3239 $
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
-- PROCEDURE:   tstReworkDefinition
--
-- DESCRIPTION: Test rework definition
--
-- ============================================================================
PROCEDURE tstReworkDefinition;
-- ===========================================================================
END tstQualityDecisionPrx;