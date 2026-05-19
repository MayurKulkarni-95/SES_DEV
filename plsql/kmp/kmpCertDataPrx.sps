CREATE OR REPLACE PACKAGE kmpCertDataPrx AS
-- ===========================================================================
--
-- Copyright (C) 2024 PSI Metals
--
-- PACKAGE:     kmpCertDataPrx
--
-- DESCRIPTION: project package for certification data.
--              certification data will store to project specific table X_QUALCERTIFDATA
--              following treatment will be simular with Marydck solution.
--
-- HISTORY:     zliu 2024-08-23 created
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-15 11:12:51 +0530 #$ $Revision: 29122 $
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
-- PROCEDURE:   bookCeritifyData
--
-- DESCRIPTION: book certified data for input characteristic
--
-- HISTORY:     dhe 2024-04-02 created
--
-- @param pi_ME_ID        material internal ID
-- @param pio_EK          event context
--
-- @throws none
--
-- ===========================================================================
PROCEDURE bookCeritifyData (
  pi_ME_ID        IN      MAT.ME_ID%TYPE
);


-- ===========================================================================
END kmpCertDataPrx;
