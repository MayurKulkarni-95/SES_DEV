CREATE OR REPLACE PACKAGE dlgPOWeightPrx AS
-- =========================================================================
--
-- Copyright (C) 2025 PSI Metals
--
-- PACKAGE:     dlgPOWeightPrx
--
-- DESCRIPTION: Handler for generic dialog actions in PO screen
--
-- HISTORY:     sbarreras 2025-01-28 created
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------
GA_CHANGEORDERWEIGHT CONSTANT VARCHAR(30) := 'CHANGEORDERWEIGHT';

-- =========================================================================
--
-- PROCEDURE:   Init
--
-- DESCRIPTION: Generic action init handler for action ChangeOrderWeight
--
--              Called from GLO_HANDLERLIST:
--                CONTEXTNAME = 'GenericAction4Metals'
--                HANDLERTYPE = 'Init'
--                CONDITION = {pi_DlgContext.ActionId} = 'CHANGEORDERWEIGHT'
--
-- Check handler creation script:
-- INSERT INTO GLO_HANDLERLIST(CONTEXTNAME,HANDLERTYPE,HANDLERNAME,SEQNO,CONDITION,SYSTEM)
-- VALUES('GenericAction4Metals','Init','dlgPOWeightPrx.init',1,'{pi_DlgContext.ActionId}=''CHANGEORDERWEIGHT''','PRJMD');
--
-- HISTORY:     sbarreras 2025-01-28 created
--
-- =========================================================================
PROCEDURE init(
  pi_DlgContext  IN  TypRDlgContext4Metals
);

-- ===========================================================================
--
-- PROCEDURE:   checkChangeOrderWeight
--
-- DESCRIPTION: Generic action check handler for action ChangeOrderWeight
--
--              Called from GLO_HANDLERLIST:
--                CONTEXTNAME = 'GenericAction4Metals'
--                HANDLERTYPE = 'checkAndReadBeforeMapping'
--                CONDITION = {pi_DlgContext.ActionId} = 'CHANGEORDERWEIGHT'
--
-- Check handler creation script:
-- INSERT INTO GLO_HANDLERLIST(CONTEXTNAME,HANDLERTYPE,HANDLERNAME,SEQNO,CONDITION,SYSTEM)
-- VALUES('GenericAction4Metals','CheckAndReadBeforeMapping','dlgPOWeightPrx.checkChangeOrderWeight',1,'{pi_DlgContext.ActionId}=''CHANGEORDERWEIGHT''','PRJMD');
--
-- HISTORY:     sbarreras 2025-01-28 created
--
-- @throws none
--
-- ===========================================================================
PROCEDURE checkChangeOrderWeight (
  pi_DlgContext     IN    TypRDlgContext4Metals
);

-- ===========================================================================
--
-- PROCEDURE:   handleChangeOrderWeight
--
-- DESCRIPTION: Generic action perform handler for action ChangeOrderWeight
--
--              Called from GLO_HANDLERLIST:
--                CONTEXTNAME = 'GenericAction4Metals'
--                HANDLERTYPE = 'perform'
--                CONDITION = {pi_DlgContext.ActionId} = 'CHANGEORDERWEIGHT'
--
-- Perform Handler creation script:
-- INSERT INTO GLO_HANDLERLIST( CONTEXTNAME,HANDLERTYPE,HANDLERNAME,SEQNO,CONDITION,SYSTEM)
-- VALUES('GenericAction4Metals','Perform','dlgPOWeightPrx.handleChangeOrderWeight',1,'{pi_DlgContext.ActionId}=''CHANGEORDERWEIGHT''','PRJMD');
--
-- HISTORY:     sbarreras 2025-01-28 created
--
-- @throws none
--
-- ===========================================================================
PROCEDURE handleChangeOrderWeight(
  pi_DlgContext     IN      TypRDlgContext4Metals,
  pio_DlgResult     IN OUT  TypTDlgResult4Metals
);

END dlgPOWeightPrx;

