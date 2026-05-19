create or replace PACKAGE kmpProcessStateL22PESPrx AS
-- =========================================================================
--
-- Copyright (C) 2012 PSI Metals
--
-- PACKAGE:     kmpProcessStateL22PESPrx
--
-- DESCRIPTION: Package to handle the custom event code in ProcessStateL22PES telegram
--

--
-- USAGE EXAMPLE: 
--
-- HISTORY:     adi 03-28-2022 created
--
-- last update $Author:apoorv $Date:: 2023-10-23 23:43:41 +0530 #$ $Revision: 1266 $
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------

-- ===========================================================================
-- PROCEDURE:   bookProcessStateL22PES
--
-- DESCRIPTION: Book Process State telegram
--
-- HISTORY:     adi 2023-07 created
--
-- ===========================================================================
PROCEDURE bookProcessStateL22PES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_Action  IN VARCHAR2
);

-- ===========================================================================
-- PROCEDURE:   bookHeatProcessStateL22PES
--
-- DESCRIPTION: Create or Update Heat material
--
-- HISTORY:     adi 2023-07 created
--
-- ===========================================================================
PROCEDURE bookHeatProcessStateL22PES;

-- ===========================================================================
-- PROCEDURE:   preBookProcessStateL22PES
--
-- DESCRIPTION: Preprocessor before booking Process State telegram
--
-- HISTORY:     lgs 2023-10 created
--
-- ===========================================================================
PROCEDURE preBookProcessStateL22PES(
  pi_TlgType IN gloTlg.typTlgType
);

-- =========================================================================
END kmpProcessStateL22PESPrx;