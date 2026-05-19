CREATE OR REPLACE PACKAGE tstMatWeightPrx AS
--%suite
--%suitepath(tstCommon)
--%rollback(auto)
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     tstMatWeightPrx
--
-- DESCRIPTION: Weight related tests 
--
-- HISTORY:     mahmed 2023-06-13 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-30 18:52:44 +0530 #$ $Revision: 369 $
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
--  NAME:        tstCommercialWeightvalid
--
--  DESCRIPTION: Test commercial weight is valid  
--
---- ============================================================================
-- %test
PROCEDURE tstCommercialWeightvalid;
-- ============================================================================
--
--  NAME:        tstCommercialWeightInvalid
--
--  DESCRIPTION: Test commercial weight is not valid 
--
---- ============================================================================
-- %test
PROCEDURE tstCommercialWeightInvalid;

-- ============================================================================
--
--  NAME:        tstProcessWeightSelected
--
--  DESCRIPTION: Test ProcessWeightSelected 
--
---- ============================================================================
-- %test
PROCEDURE tstProcessWeightSelected;
-- ============================================================================
--
--  NAME:        tstCommercialWeightSelected
--
--  DESCRIPTION: Test CommercialWeightSelected 
--
---- ============================================================================
-- %test
PROCEDURE tstCommercialWeightSelected;

-- ============================================================================
END tstMatWeightPrx;
