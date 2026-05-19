create or replace PACKAGE kmpSAPCoilStatusSndPrx AS
-- ===========================================================================
--
-- Copyright (C) 2017 PSI Metals
--
-- PACKAGE:     kmpSAPCoilStatusSndPrx
--
-- HISTORY:     lgs 2023-11-23 created
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-27 12:17:28 +0530 #$ $Revision: 29500 $
--
-- ===========================================================================

-- global constants
-- ----------------

COIL_STATUS_CHARNAME  CONSTANT VARCHAR2(20 CHAR) := 'ZTIPOENV';
COIL_STATUS_CREATED   CONSTANT VARCHAR2(1  CHAR) := 'A';
COIL_STATUS_MODIFIED  CONSTANT VARCHAR2(1  CHAR) := 'M';
COIL_STATUS_DELETED   CONSTANT VARCHAR2(1  CHAR) := 'D';
CREATION_MSG_TAG      CONSTANT VARCHAR2(20 CHAR) := 'CoilCreation';

-- global types
-- ------------

-- global variables
-- ----------------

-- =========================================================================
--
-- PROCEDURE:    prepCoilStatusSnd
--
-- DESCRIPTION:  prepare data and insert to SAPT_tables for
--               telegram CoilStatusSnd
--
-- @throws       gloErr4ERP.NotExistGMData
--               - if no data found in ERP_GMDATA to pio_EC
--               gloErr4GLO.NotNullColumn
--               - if pio_EC.ME_ID is NULL
--               gloErr4GLO.RowNotExist
--               - if Mat row entry to pio_EC.ME_ID not exists

--
-- =========================================================================
PROCEDURE prepCoilStatusSnd(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
 ,pi_TransferBuffer IN     gloERPTypeDefPrj.typTransferBuffer
);

-- =========================================================================
--
-- PROCEDURE:    errorCoilStatusSnd
--
-- DESCRIPTION:  error handling for telegram CoilStatusSnd (option)
--
-- @param        generated
--
-- @throws       none
--
-- =========================================================================
PROCEDURE errorCoilStatusSnd(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
);

-- =========================================================================
--
-- PROCEDURE:    postCoilStatusSnd
--
-- DESCRIPTION:  post handling for telegram CoilStatusSnd (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'postTlgSend'
--               - e.g. Condition = {pio_EC.MessageType}='CoilStatusSnd'
--
-- @throws       none
--
-- =========================================================================
PROCEDURE postCoilStatusSnd(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
);

-- ===========================================================================
END kmpSAPCoilStatusSndPrx;