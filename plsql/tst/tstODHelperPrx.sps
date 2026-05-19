CREATE OR REPLACE PACKAGE tstODHelperPrX AS
-- ===========================================================================
--
-- Copyright (C) 2019 PSI Metals
--
-- PACKAGE:     tstODHelperPrX
--
-- DESCRIPTION: Tools for OD tests.
--
-- HISTORY:     MA 2023-06-27 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-30 18:55:28 +0530 #$ $Revision: 370 $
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
-- PROCEDURE:   exeProdOrderOD2POL
--
-- DESCRIPTION: Prepare and process the ProdOrderOD2POL message.
--
-- HISTORY:     mahmed 2023-06-27 created
--
-- ===========================================================================
PROCEDURE exeProdOrderOD2POL (
        pio_Tlg IN OUT NOCOPY TLGODXPOLPRJ.TProdOrderOD2POL
);

-- =========================================================================
END;

