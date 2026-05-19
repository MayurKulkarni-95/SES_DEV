CREATE OR REPLACE PACKAGE entAnlagePrx AS
-- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     entAnlagePrx
--
-- DESCRIPTION: project specific things for table Anlage
--
--
-- HISTORY:     MAH 2023-06-06 created
--
--
-- =========================================================================

-- global constants
-- ----------------
LINE_SE_CR_PCL1   CONSTANT ANLAGE.ANLAGE%TYPE := 'SE-CR-PCL1';
LINE_SE_HR_HRM1   CONSTANT ANLAGE.ANLAGE%TYPE := 'SE-HR-HRM1';
LINE_SE_RP_PAL    CONSTANT ANLAGE.ANLAGE%TYPE := 'SE-RP-PAL';
LINE_SE_ST_CCS1   CONSTANT ANLAGE.ANLAGE%TYPE := 'SE-ST-CCS1';
LINE_SE_ST_CCS2   CONSTANT ANLAGE.ANLAGE%TYPE := 'SE-ST-CCS2';
LINE_SE_WH_WHS    CONSTANT ANLAGE.ANLAGE%TYPE := 'SE-WH-WHS';
LINE_EXT_SECOR    CONSTANT ANLAGE.ANLAGE%TYPE := 'SC-RP-INL1';
LINE_EXT_AMDSPL   CONSTANT ANLAGE.ANLAGE%TYPE := 'AS-CR-PCL1';
LINE_EXT_AMDSRP   CONSTANT ANLAGE.ANLAGE%TYPE := 'AS-RP-INL1';
LINE_QC           CONSTANT ANLAGE.ANLAGE%TYPE := 'QC';
LINE_RTS          CONSTANT ANLAGE.ANLAGE%TYPE := 'RTS';

LINETYPE_PL       CONSTANT ANLAGE.ANLAGENART%TYPE := 'PL';
LINETYPE_PA       CONSTANT ANLAGE.ANLAGENART%TYPE := 'PA';
LINETYPE_EPL      CONSTANT ANLAGE.ANLAGENART%TYPE := 'EPL';
LINETYPE_TL       CONSTANT ANLAGE.ANLAGENART%TYPE := 'TL';
LINETYPE_REP      CONSTANT ANLAGE.ANLAGENART%TYPE := 'REP';



-- global types
-- ------------

-- global variables
-- -----------------
-- =========================================================================

END entAnlagePrx;
--
/
