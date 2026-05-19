CREATE OR REPLACE PACKAGE tstSOCompletionStatusPrx AS
--%suite
--%suitepath(tstCommon)
--%rollback(auto)
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstSOCompletionStatusPrx
--
-- DESCRIPTION: Testing Sales Order Status  
--
-- HISTORY:     mahmed 2023-06-21 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-22 18:04:22 +0530 #$ $Revision: 299 $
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
--  NAME:        tstNC
--
--  DESCRIPTION: Test NC (No cumplimentado) 
--
---- ============================================================================
-- %test
PROCEDURE tstNC;

-- ============================================================================
--
-- PROCEDURE:   tstEX
--
-- DESCRIPTION: Test EX (Exceso de cumplimentacion Overfilled)
--
-- ============================================================================
-- %test
PROCEDURE tstEX;

-- ============================================================================
--
-- PROCEDURE:   tstCP
--
-- DESCRIPTION: Test EX (Cumplimentado Filled)
--
-- ============================================================================
-- %test
PROCEDURE tstCP;

-- ============================================================================
END tstSOCompletionStatusPrx;
