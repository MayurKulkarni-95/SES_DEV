CREATE OR REPLACE PACKAGE dlgProdPESPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     dlgProdPESPrx
--
-- DESCRIPTION: project specific procedures around dialog functions in the
--              production environment
--
-- last update $Author: rsalt $ $Date:: 2023-10-09 14:25:07 +0530 #$ $Revision: 1158 $
--
-- ===========================================================================

-- global constants
-- ----------------
GA_HRM_PRODUCTION             CONSTANT VARCHAR(30) := 'HRM_PRODUCTION';
-- global types
-- ------------

-- global variables
-- ----------------

-- ===========================================================================
--
-- PROCEDURE:   handleHRMProduction
--
-- DESCRIPTION: handles the HRMProduction action from a Line Production screen.
--
-- @param pi_DlgContext   dialog context
-- @param pio_DlgResult   dialog result
--
-- @throws none
--
-- ===========================================================================
PROCEDURE handleHRMProduction (
  pi_DlgContext  IN     TypRDlgContext4Metals,
  pio_DlgResult  IN OUT TypTDlgResult4Metals
);


END dlgProdPESPrx;
