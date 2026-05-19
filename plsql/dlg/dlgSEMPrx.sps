CREATE OR REPLACE PACKAGE dlgSEMPrx AS
-- ================================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:        dlgSEMPrx
--
-- DESCRIPTION:    Project specific functions for SEM PG view
--
-- (PRJ) last update $Author: rsalt $ $Date:: 2023-08-31 22:43:07 +0530 #$ $Revision: 794 $
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------
GA_SEND_ORDERDATA_TO_ESMERALDA             CONSTANT VARCHAR(30) := 'SEND_ORDERDATA_TO_ESMERALDA';
-- =========================================================================
--
-- PROCEDURE:   insSEM_PGATTACHMENT_VD
--
-- DESCRIPTION: Handles insert initiated by instead of trigger on view
--              SEM_PGATTACHMENT_VD.
--              Uses the GLO_ATTACHMENT functions to handle the insert.
--              This wrapper is only for additional checks.
--
-- PRECONDITION:
--
-- @param pi_GLO_AttachmentNew      new record with copied columns
--                                  from master view (from instead-of-trigger)
-- @param pi_GLO_AttachmentRefNew   new record with copied columns
--                                  from master view (from instead-of-trigger)
--
-- @throws none
--
-- =========================================================================

PROCEDURE insSEM_PGATTACHMENT_VD (
  pi_GLO_AttachmentNew    IN      GLO_Attachment%ROWTYPE,
  pi_GLO_AttachmentRefNew IN      GLO_AttachmentRef%ROWTYPE);

-- =========================================================================
--
-- PROCEDURE:   updSEM_PGATTACHMENT_VD
--
-- DESCRIPTION: Handles update initiated by instead of trigger on view
--              SEM_PGATTACHMENT_VD.
--              Uses the GLO_ATTACHMENT functions to handle the insert.
--              This wrapper is only for additional checks.
--
-- PRECONDITION:
--
-- @param pi_GLO_AttachmentOld      old record with copied columns
--                                  from master view (from instead-of-trigger)
-- @param pi_GLO_AttachmentNew      new pre-loaded record with copied columns
--                                  from master view (from instead-of-trigger)
-- @param pi_GLO_AttachmentRefOld   old record with copied columns
--                                  from master view (from instead-of-trigger)
-- @param pi_GLO_AttachmentRefNew   new pre-loaded record with copied columns
--                                  from master view (from instead-of-trigger)
--
-- @throws none
--
-- =========================================================================
PROCEDURE updSEM_PGATTACHMENT_VD (
  pi_GLO_AttachmentOld    IN      GLO_Attachment%ROWTYPE,
  pi_GLO_AttachmentNew    IN      GLO_Attachment%ROWTYPE,
  pi_GLO_AttachmentRefOld IN      GLO_AttachmentRef%ROWTYPE,
  pi_GLO_AttachmentRefNew IN      GLO_AttachmentRef%ROWTYPE);

-- =========================================================================
--
-- PROCEDURE:   delSEM_PGATTACHMENT_VD
--
-- DESCRIPTION: Handles update initiated by instead of trigger on view
--              SEM_PGATTACHMENT_VD.
--              Uses the GLO_ATTACHMENT functions to handle the insert.
--              This wrapper is only for additional checks.
--
-- PRECONDITION:
--
-- @param pi_GLO_AttachmentOld      old record with copied columns
--                                  from master view (from instead-of-trigger)
-- @param pi_GLO_AttachmentRefOld   old record with copied columns
--                                  from master view (from instead-of-trigger)
--
-- @throws none
--
-- =========================================================================
PROCEDURE delSEM_PGATTACHMENT_VD (
  pi_GLO_AttachmentOld    IN      GLO_Attachment%ROWTYPE,
  pi_GLO_AttachmentRefOld IN      GLO_AttachmentRef%ROWTYPE);

-- ===========================================================================
--
-- PROCEDURE:   handleSendDataToEsmeralda
--
-- DESCRIPTION: handles the addLine action from a PoMdEdit screen.
--  The handling is passed on to the handler GlobalPoMdEdit/handleAddPoStepLineMd
--
-- @param pi_DlgContext   dialog context
-- @param pio_DlgResult   dialog result
--
-- @throws none
--
-- ===========================================================================
PROCEDURE handleSendDataToEsmeralda (
  pi_DlgContext  IN     TypRDlgContext4Metals,
  pio_DlgResult  IN OUT TypTDlgResult4Metals);

END dlgSEMPrx;
