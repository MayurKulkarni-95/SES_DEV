create or replace PACKAGE kmpLabelPrintPrx AS
-- ===========================================================================
--
-- Copyright (C) 2024 PSI Metals
--
-- PACKAGE:     kmpLabelPrintPrx
--
-- DESCRIPTION: Sending of IPC message for interface PRINTER.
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
-- PROCEDURE:   getLabelFormat
--
-- DESCRIPTION: Return label format
--
-- ===========================================================================
FUNCTION getLabelFormat(
  pi_MAT IN        MAT%ROWTYPE
) RETURN VARCHAR2;

-- ===========================================================================
--
-- PROCEDURE:   printMatLabel
--
-- DESCRIPTION: asynchronous call for creation of telegram LabelSnd.
--
-- HISTORY:     Generated on Sat Aug 24 10:13:17 BST 2024
--
-- ===========================================================================
PROCEDURE printMatLabel(
  pio_MatPrjRec      IN OUT  gloDefPrj.TypMatprjRec,
  pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj,  
  pi_Printer         IN      VARCHAR2 := NULL,
  pi_NumberOfLabels  IN      NUMBER := 1,
  pi_External        IN      BOOLEAN := FALSE,
  pi_SetPrintedDate  IN      BOOLEAN := TRUE,
  pi_Queue           IN      VARCHAR2 := 'I748'
);


END kmpLabelPrintPrx;
