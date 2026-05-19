CREATE OR REPLACE PACKAGE entAgStammdatenPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     entAgStammdatenPrx
--
-- DESCRIPTION: project specific things for table Ag_Stammdaten
--
-- HISTORY:     MAH 2023-06-06 created
--
-- last update $Author: mahmed $ $Date:: 2023-06-06 15:45:05 +0530 #$ $Revision: 121 $
--
-- ===========================================================================

-- global constants
-- ----------------
POSTEPTYPE_PL     CONSTANT AG_STAMMDATEN.AGTYP%TYPE := 'PL';
POSTEPTYPE_TL     CONSTANT AG_STAMMDATEN.AGTYP%TYPE := 'TL';
POSTEPTYPE_FQC    CONSTANT AG_STAMMDATEN.AGTYP%TYPE := 'FQC';
POSTEPTYPE_PAC    CONSTANT AG_STAMMDATEN.AGTYP%TYPE := 'PAC';
POSTEPTYPE_IQC    CONSTANT AG_STAMMDATEN.AGTYP%TYPE := 'IQC';
POSTEPTYPE_REP    CONSTANT AG_STAMMDATEN.AGTYP%TYPE := 'REP';
POSTEPTYPE_CC     CONSTANT AG_STAMMDATEN.AGTYP%TYPE := 'CC';
POSTEPTYPE_HR     CONSTANT AG_STAMMDATEN.AGTYP%TYPE := 'HR';
POSTEPTYPE_RTS    CONSTANT AG_STAMMDATEN.AGTYP%TYPE := 'RTS';

-- global types
-- ------------

-- global variables
-- ----------------


END;


