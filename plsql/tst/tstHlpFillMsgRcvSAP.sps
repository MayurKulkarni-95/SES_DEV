CREATE OR REPLACE PACKAGE tstHlpFillMsgRcvSAP AS
-- ===========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- PACKAGE:     tstHlpFillMsgRcvSAP
--
-- DESCRIPTION: Helper package for filling the message structure of recieve messages.
--
-- HISTORY:     parul 2020-01-08 created
--
-- last update $Author: apatra $ $Date:: 2023-10-24 19:43:12 +0530 #$ $Revision: 1284 $
--
-- ===========================================================================

-- global constants
-- ----------------

POKindProd                  CONSTANT   FAU.Auftragsart%TYPE := 'P';
MATSUFFIX                   CONSTANT   VARCHAR2(13)         := 'Tst_Mat_Mstr_';
GRADE_SUFFIX                CONSTANT   VARCHAR2(10)         := 'ERP_GRADE';
PLANT                       CONSTANT   VARCHAR2(4)          := '1000';
WERKS                       CONSTANT   VARCHAR2(5)          := '1000';
TARGET_QUANTITY             CONSTANT   NUMBER               := 1000000;
SO_TEMPLATE_DEPARTMENT      CONSTANT   VARCHAR2(20)         := 'Sales department';
SO_TEMPLATE_CUSTOMERID      CONSTANT   VARCHAR2(10)         := '10000';

CAMPAIGNTYPE_UTTEST1        CONSTANT PLG_CAMPAIGN.CAMPAIGNTYPE%TYPE := 'UTTest1';
CAMPAIGNTYPE_UTTEST2        CONSTANT PLG_CAMPAIGN.CAMPAIGNTYPE%TYPE := 'UTTest2';

-- global types
-- ------------
TYPE typRecOrdDetails IS RECORD (
  OrderId          TAP.ORDERID%TYPE,
  OrderItemId      TAP.ORDERITEMID%TYPE,
  CustomerId       DEMAND.CUSTOMERID%TYPE,
  VBELN            VARCHAR(10),
  NumOfMat         NUMBER := 1
);

TYPE typTabOrdDetails IS TABLE OF typRecOrdDetails;

TYPE typRecMatDetails IS RECORD (
  OrderId          TAP.ORDERID%TYPE,
  OrderItemId      TAP.ORDERITEMID%TYPE,
  VBELN            VARCHAR(10),
  ERPMaterialNr    MAT.ERPMATERIALNR%TYPE,
  ERPChargeNr      MAT.ERPCHARGENR%TYPE
);

TYPE typTabMatDetails IS TABLE OF typRecMatDetails;

-- global variables
-- ----------------
POCHARLIST   tstDataGenSAP.TypTabChar  := tstDataGenSAP.TypTabChar(
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'INNOPCSTGT',
                                                pi_NValue     => 5 ,
                                                pi_Unit       => 'PCS'
                                            ),
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'OUTNOPCSTGT',
                                                pi_NValue     => 5,
                                                pi_Unit       => 'PCS'
                                            ),
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'HARDNESS',
                                                pi_CValue     => 'HARD'
                                            )
                                          );

OPCHARLIST   tstDataGenSAP.TypTabChar  := tstDataGenSAP.TypTabChar(
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'OUTWEIGHTTGT',
                                                pi_NValue     => 10000000,
                                                pi_Unit       => 'kg'
                                            ),
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'INNOPCSTGT',
                                                pi_NValue     => 5 ,
                                                pi_Unit       => 'PCS'
                                            ),
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'OUTNOPCSTGT',
                                                pi_NValue     => 5,
                                                pi_Unit       => 'PCS'
                                            )
                                          );

LINEOPCHARLIST   tstDataGenSAP.TypTabChar  := tstDataGenSAP.TypTabChar(
                                                tstDataGenSAP.createTestChar(
                                                    pi_CharName   => 'AUSBRINGEN',
                                                    pi_NValue     => 1
                                                )
                                              );
SOITEMCHAR   tstDataGenSAP.TypTabChar  := tstDataGenSAP.TypTabChar(
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'IQ_ID',
                                                pi_CValue     => '1000001900000000000'
                                            ),
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'CC_YN',
                                                pi_CValue     => 'Y'
                                            ),
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'POKIND',
                                                pi_CValue     => '3'
                                            ),
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'THICKNESS',
                                                pi_NValue     => 1200 ,
                                                pi_Unit       => 'mm'
                                            ),
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'WIDTH',
                                                pi_NValue     => 1000 ,
                                                pi_Unit       => 'mm'
                                            ),
                                            tstDataGenSAP.createTestChar(
                                                pi_CharName   => 'LENGTH',
                                                pi_NValue     => 200 ,
                                                pi_Unit       => 'mm'
                                            )
                                          );

LC_STD_NOOPS   tstCommon.typTabPOLineTestCfg  := tstCommon.typTabPOLineTestCfg(
                                                   tstCommon.createTestConfigRec(
                                                     pi_PoStepType => 'UTCG',
                                                     pi_LineType   => 'UTCG',
                                                     pi_Line       => 'UTCG1',
                                                     pi_ProxyUsage => gloDef.PROXYUSAGE_STANDARD
                                                   ),
                                                   tstCommon.createTestConfigRec(
                                                     pi_PoStepType => 'UTBLA',
                                                     pi_LineType   => 'UTBLA',
                                                     pi_Line       => 'UTBLA1',
                                                     pi_ProxyUsage => gloDef.PROXYUSAGE_STANDARD
                                                   )
                                                 );


TEMPCRECHAR   tstDataGenSAP.TypTabChar  := tstDataGenSAP.TypTabChar(
                                                   tstDataGenSAP.createTestChar(
                                                     pi_CharName   => 'FLAGCREATEPOTEMPLATE',
                                                     pi_CValue     => 'Y'
                                                   )
                                                 );

SHIPMENTCHARLIST   tstDataGenSAP.TypTabChar  := tstDataGenSAP.TypTabChar(
                                                tstDataGenSAP.createTestChar(
                                                      pi_CharName   => 'FREIGHTCODE',
                                                      pi_CValue     => '1000'
                                                   ),
                                                  tstDataGenSAP.createTestChar(
                                                      pi_CharName   => 'FREIGHTCODE2',
                                                      pi_CValue     => '2000'
                                                   ),
                                                  tstDataGenSAP.createTestChar(
                                                      pi_CharName   => 'CARRIERNAME',
                                                      pi_CValue     => 'Test123'
                                                   ),
                                                  tstDataGenSAP.createTestChar(
                                                      pi_CharName   => 'LOADWEIGHTMAX',
                                                      pi_NValue     =>  5,
                                                      pi_Unit       => 'TON'
                                                   )
                                                 );

DELIVERYORDCHARLIST tstDataGenSAP.TypTabChar  := tstDataGenSAP.TypTabChar(
                                                tstDataGenSAP.createTestChar(
                                                      pi_CharName   => 'SOLD_TO_PARTY',
                                                      pi_CValue     => 'Te10'
                                                   ),
                                                  tstDataGenSAP.createTestChar(
                                                      pi_CharName   => 'TRANSPORTZONE',
                                                      pi_CValue     => 'TRS20'
                                                   )
                                                );


-- ===========================================================================
--
-- PROCEDURE:   fillTlgHeader
--
-- DESCRIPTION: fill the header for a telegram message.
--
-- HISTORY:     parul 2020-01-08 created
--
-- @param pi_TlgName  Name of message
-- @param pio_Header  header of the message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillTlgHeader (
  pi_TlgName          IN              VARCHAR2,
  pio_Header          IN OUT  NOCOPY  tlgSAPxPSIPrj.THeader
);

-- ===========================================================================
--
-- PROCEDURE:   initSORcvSalesOrder
--
-- DESCRIPTION: Initialize the SalesOrdRcv message structure for Sales order.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderPrefix    order prefix
-- @param pi_NrSO           sales order number
-- @param pi_Function       function of message
-- @param pi_SOKind         sales order kind
-- @param pio_SalesOrdRcv   adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE initSORcvSalesOrder (
  pi_OrderPrefix      IN              VARCHAR2 := 'SO_',
  pi_NrSO             IN              NUMBER := 1,
  pi_Function         IN              VARCHAR2 := 'I',--INSERT
  pi_SOKind           IN              VARCHAR2 := 'MTS',
  pio_SalesOrdRcv     IN OUT  NOCOPY  tlgSAPxPSIPrj.TSalesOrdRcv
);

-- ===========================================================================
--
-- PROCEDURE:   initSORcvSalesOrdItem
--
-- DESCRIPTION: Initialize the SalesOrdRcv message structure for SalesOrdItem.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number
-- @param pi_NrSOI          sales order item number
-- @param pi_Function       function of message
-- @param pi_Unit           unit
-- @param pio_SalesOrdRcv   adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE initSORcvSalesOrdItem (
  pi_OrderNum         IN              VARCHAR2 ,
  pi_NrSOI            IN              NUMBER := 2,
  pi_Function         IN              VARCHAR2 := 'I',--INSERT
  pi_Unit             IN              VARCHAR2 := 'KG',
  pio_SalesOrdRcv     IN OUT  NOCOPY  tlgSAPxPSIPrj.TSalesOrdRcv
);

-- ===========================================================================
--
-- PROCEDURE:   fillSORcvSalesOrdChar
--
-- DESCRIPTION: fill the characteristics for Sales order in SalesOrdRcv.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number of the PO
-- @param pi_SOChar         sales order characteristics
-- @param pio_SalesOrder    adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillSORcvSalesOrdChar (
  pi_OrderNum         IN              VARCHAR2,
  pi_SOChar           IN              tstDataGenSAP.TypChar,
  pio_SalesOrder      IN OUT  NOCOPY  tlgSAPxPSIPrj.TZSalesOrder
);

-- ===========================================================================
--
-- PROCEDURE:   fillSORcvSalesOrdItemChars
--
-- DESCRIPTION: fill the characteristics for Sales order Item in SalesOrdRcv.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number of the PO
-- @param pi_PosNr          sales order item number
-- @param pi_SOIChar        sales order item char
-- @param pio_SalesOrdItem  adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillSORcvSalesOrdItemChars (
  pi_OrderNum         IN              VARCHAR2,
  pi_PosNr            IN              VARCHAR2,
  pi_SOIChar          IN              tstDataGenSAP.TypChar ,
  pio_SalesOrdItem    IN OUT  NOCOPY  tlgSAPxPSIPrj.TZSalesOrdItem
);

-- ===========================================================================
--
-- PROCEDURE:   fillSORcvSOIScheduleChar
--
-- DESCRIPTION: fill the characteristics for Sales order Item Schedule in SalesOrdRcv.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number of the PO
-- @param pi_PosNr          sales order item number
-- @param pi_UPosNr         sales order item schedule number
-- @param pi_SOISChar       sales order item schedule char
-- @param pio_SOISchedule   adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillSORcvSOIScheduleChar (
  pi_OrderNum         IN              VARCHAR2,
  pi_PosNr            IN              VARCHAR2,
  pi_UPosNr           IN              VARCHAR2,
  pi_SOISChar         IN              tstDataGenSAP.TypChar,
  pio_SOISchedule     IN OUT  NOCOPY  tlgSAPxPSIPrj.TZSOISchedule
);

-- ===========================================================================
--
-- PROCEDURE:   fillSORcvChar
--
-- DESCRIPTION: fill the characteristics for SO, SOI or SOI Schedule in SalesOrdRcv.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number of the PO
-- @param pi_PosNr          sales order item number
-- @param pi_UPosNr         sales order item schedule number
-- @param pi_tSORcvChar     sales order rcv characteristics
-- @param pi_Struct2Fill    flag if structured should be filled
-- @param pio_SalesOrdRcv   adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillSORcvChar (
  pi_OrderNum         IN              VARCHAR2,
  pi_PosNr            IN              VARCHAR2 := NULL,
  pi_UPosNr           IN              VARCHAR2 := NULL,
  pi_tSORcvChar       IN              tstDataGenSAP.TypTabChar := tstDataGenSAP.TypTabChar(),
  pi_Struct2Fill      IN              VARCHAR2, --- SO, SOI, SOIS(SOISchedule)
  pio_SalesOrdRcv     IN OUT  NOCOPY  tlgSAPxPSIPrj.TSalesOrdRcv
);

-- ===========================================================================
--
-- PROCEDURE:   fillSORcvSalesOrdText
--
-- DESCRIPTION: fill the Text for Sales order in SalesOrdRcv.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number of the PO
-- @param pio_SalesOrder    adapted message part
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillSORcvSalesOrdText (
  pi_OrderNum         IN              VARCHAR2,
  pio_SalesOrder      IN OUT  NOCOPY  tlgSAPxPSIPrj.TZSalesOrder
);

-- ===========================================================================
--
-- PROCEDURE:   fillSORcvSOIScheduleText
--
-- DESCRIPTION: fill the text for Sales order Item Schedule in SalesOrdRcv.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number of the PO
-- @param pi_PosNr          order item position number
-- @param pi_UPosNr         order item position schedule
-- @param pio_SOISchedule   adapted message part
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillSORcvSOIScheduleText (
  pi_OrderNum         IN              VARCHAR2,
  pi_PosNr            IN              VARCHAR2,
  pi_UPosNr           IN              VARCHAR2,
  pio_SOISchedule     IN OUT  NOCOPY  tlgSAPxPSIPrj.TZSOISchedule
);

-- ===========================================================================
--
-- PROCEDURE:   fillSORcvSOIText
--
-- DESCRIPTION: fill the text for Sales order Item in SalesOrdRcv.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number of the PO
-- @param pi_PosNr          order item position number
-- @param pio_SalesOrdItem  adapted message part
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillSORcvSOIText (
  pi_OrderNum         IN              VARCHAR2,
  pi_PosNr            IN              VARCHAR2,
  pio_SalesOrdItem    IN OUT  NOCOPY  tlgSAPxPSIPrj.TZSalesOrdItem
);

-- ===========================================================================
--
-- PROCEDURE:   fillSORcvText
--
-- DESCRIPTION: fill the text for SO, SOI or SOI Schedule.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number of the PO
-- @param pi_PosNr          order item position number
-- @param pi_UPosNr         order item position schedule
-- @param pi_Struct2Fill    determines which structure should be filled
-- @param pio_SalesOrdRcv   adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillSORcvText (
  pi_OrderNum         IN              VARCHAR2,
  pi_PosNr            IN              VARCHAR2 := NULL,
  pi_UPosNr           IN              VARCHAR2 := NULL,
  pi_Struct2Fill      IN              VARCHAR2, --- SO, SOI, SOIS(SOISchedule)
  pio_SalesOrdRcv     IN OUT  NOCOPY  tlgSAPxPSIPrj.TSalesOrdRcv
);

-- ===========================================================================
--
-- PROCEDURE:   initSORcvSOISchedule
--
-- DESCRIPTION: Initialize the SalesOrdRcv message structure for SOISchedule .
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number
-- @param pi_PosNr          order item position number
-- @param pi_NrSOIS         sales order item schedule number
-- @param pio_SalesOrdRcv   adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE initSORcvSOISchedule (
  pi_OrderNum         IN              VARCHAR2 ,
  pi_PosNr            IN              VARCHAR2 ,
  pi_NrSOIS           IN              NUMBER := 2,
  pio_SalesOrdRcv     IN OUT  NOCOPY  tlgSAPxPSIPrj.TSalesOrdRcv
);

-- ===========================================================================
--
-- PROCEDURE:   fillSORcvSOIAnalysisElem
--
-- DESCRIPTION: fill the given analysis element for SOI in SalesOrdRcv.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pi_OrderNum       order number of the PO
-- @param pi_PosNr          order item position number
-- @param pi_AnaElem        analysis element
-- @param pio_SalesOrdRcv   adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE fillSORcvSOIAnalysisElem (
  pi_OrderNum         IN              VARCHAR2,
  pi_PosNr            IN              VARCHAR2 := NULL,
  pi_AnaElem          IN              VARCHAR2 := 'C',
  pio_SalesOrdRcv     IN OUT  NOCOPY  tlgSAPxPSIPrj.TSalesOrdRcv
);

-- ===========================================================================
--
-- PROCEDURE:   calcCounters4SORcv
--
-- DESCRIPTION: Calculate all the counters based on the data in the message structure for SalesOrdRcv.
--
-- HISTORY:     parul 2020-01-09 created
--
-- @param pio_SalesOrdRcv   adapted message
--
-- @throws none
--
-- ===========================================================================
PROCEDURE calcCounters4SORcv (
  pio_SalesOrdRcv     IN OUT  NOCOPY  tlgSAPxPSIPrj.TSalesOrdRcv
);

-- ===========================================================================
END tstHlpFillMsgRcvSAP;

