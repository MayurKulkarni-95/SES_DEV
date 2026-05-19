CREATE OR REPLACE PACKAGE tstHlpGetMsgRcvSAP AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- PACKAGE:     tstHlpGetMsgRcvSAP
--
-- DESCRIPTION: helper package to get the filled message structure.
--
-- HISTORY:     parul 2020-01-08 created
--
-- last update $Author: apatra $ $Date:: 2023-10-24 19:43:12 +0530 #$ $Revision: 1284 $
--
-- ===========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- ----------------

MATCHARLIST       tstDataGenSAP.TypTabChar  := tstDataGenSAP.TypTabChar(
                                                 tstDataGenSAP.createTestChar(
                                                     pi_CharName   => 'BEMERKUNG',
                                                     pi_CValue     => 'From AutoMatic TestCase'
                                                 ),
                                                 tstDataGenSAP.createTestChar(
                                                     pi_CharName   => 'BREITE',
                                                     pi_CValue     => '1000'
                                                 ),
                                                 tstDataGenSAP.createTestChar(
                                                     pi_CharName   => 'DICKE',
                                                     pi_CValue     => '200'
                                                 ),
                                                 tstDataGenSAP.createTestChar(
                                                     pi_CharName   => 'LAENGE',
                                                     pi_CValue     => '11200'
                                                 )
                                               );


-- ===========================================================================
--
-- PROCEDURE:   getSalesOrderRcv
--
-- DESCRIPTION: default fill of the message structure SalesOrderRcv.
--
-- HISTORY:     parul 2019-09-09 created
--
-- ===========================================================================
PROCEDURE  getSalesOrderRcv(
  pi_SOPreFix         IN      VARCHAR2 := 'SO_',
  pi_OrderKind        IN      VARCHAR2 := 'MTS',
  pi_SOFunction       IN      VARCHAR2 := 'I',
  pi_tSOChar          IN      tstDataGenSAP.TypTabChar := tstDataGenSAP.TypTabChar(),
  pi_tSOIChar         IN      tstDataGenSAP.TypTabChar := tstHlpFillMsgRcvSAP.SOITEMCHAR,
  pi_tSOISChar        IN      tstDataGenSAP.TypTabChar := tstDataGenSAP.TypTabChar(),
  pi_NrSO             IN      NUMBER := 1,
  pio_SalesOrdRcv     IN  OUT  tlgSAPxPSIPrj.TSalesOrdRcv
);

-- ===========================================================================
END tstHlpGetMsgRcvSAP;

