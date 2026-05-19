CREATE OR REPLACE PACKAGE tstSAPHelperPrX AS
-- ===========================================================================
--
-- Copyright (C) 2019 PSI Metals
--
-- PACKAGE:     tstSAPHelperPrX
--
-- DESCRIPTION: Tools for SAP tests.
--
-- HISTORY:     fn 2019-12-18 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-22 20:37:30 +0530 #$ $Revision: 308 $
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
-- PROCEDURE:   exeSalesOrdRcv
--
-- DESCRIPTION: Prepare and process the SalesOrdRcv message.
--
-- HISTORY:     mahmed 2023-06-22 created
--
-- ===========================================================================
PROCEDURE exeSalesOrdRcv (
        pio_Tlg IN OUT NOCOPY tlgSAPxPSIPrj.TSalesOrdRcv
);

-- =========================================================================
END;

