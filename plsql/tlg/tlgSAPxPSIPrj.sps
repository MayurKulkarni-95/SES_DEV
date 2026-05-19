CREATE OR REPLACE PACKAGE tlgSAPxPSIPrj
AS
-- ===========================================================================
-- last update $Author: zhanbo $ $Date:: 2024-04-09 19:16:20 +0530 #$ $Revision: 4272 $
-- ===========================================================================
-- PACKAGE:     tlgSAPxPSIPrj
-- .
-- DESCRIPTION: TAM (Telegram Access Model) Library
-- XTDL version: 1.1 2024-04-02
-- XTDL comment: 
-- Project: AMSESTP 
-- .
-- .
-- HISTORY:     Generated with version 5.24.2-metals on Tue Apr 02 10:52:06 CEST 2024
-- .
-- Used tamgen properties (PlSqlGen.XXX) :
--   default length for VARCHAR2, when length = -1 in XTDL
--     defaultVarcharLength      255
--   prefix of the generated dispatch package
--     dispatchPkgPrefix         kmp
--   name of the utility packaged referenced by the generated packages
--     encodingPackage           tc_csvbuf3
--   using of encoding rules set in metadata for CSV buffer format
--     forceEncRules             false
--   automatic generation of identifiers with using the dictionary
--     genAlias4Idents           false
--   generate Arb SPB file
--     genArbSPB                 false
--   generate Arb SPS file
--     genArbSPS                 false
--   automatic generation of identifiers with a maximum length of 30 (variables) or 27 (type names). see genCutMaxLength
--     genCutIdents              true
--   maximum length for automatic generation of identifiers
--     genCutMaxLength           30
--   generate Dispatch Package
--     genDispatchPkg            false
--   generate GTO support for version 1
--     genGTOAccess              false
--   generate GTO support for version 2
--     genGTOAccess2             true
--   generate GTO support for version 3
--     genGTOAccess3             false
--   generate GTO support with loading direct from CSVBUF into table of GTOATTR and writing from table of GTOATTR direct into CSVBUF
--     genGTODirectReadWrite     true
--   generate Gen SPB file
--     genGenSPB                 false
--   generate Gen SPS file
--     genGenSPS                 false
--   generate Arb SPS file
--     genHandlersPkg            false
--   generate the package trailer
--     genPkgTrailer             true
--   generate nested definitions for arrays of records.
--     genRecordArrays           true
--   generates references for choices to use less memory.
--     genRef4ChoiceElements     false
--   generation of functions for serializing. CSV payload by copy
--     genSerializeFunc          false
--   generation of procedures for serializing. CSV payload by reference
--     genSerializeProc          true
--   which version of TC access should be used. false=V1 value by copy / true=V2 value by reference
--     genTCAccess2              true
--   generate constants for telegramm types
--     genTlgConsts              true
--   prefix of the generated handlers package
--     handlersPkgPrefix         kmp
--   prefix of the generated telegram package
--     pkgPrefix                 tlg
--   suffix of the generated telegram package
--     pkgSuffix                 Prj
--   extension for package specification files
--     spbFileExt                .spb
--   prefix for package specification files
--     spbFilePrefix             
--   suffix for package specification files
--     spbFileSuffix             
--   extension for package specification files
--     spsFileExt                .sps
--   prefix for package specification files
--     spsFilePrefix             
--   suffix for package specification files
--     spsFileSuffix             
--   template to use when replacing the csvbuf3Template
--     tc_csvbuf3.spb-template   
--   Directory where the templates are stored for the generation of
--   * Arb kmp$$MODULE$$ArbPrx
--   * Ipc gloIpc$$MODULE$$Prx
--   * Gen kmp$$MODULE$$GenPrx
--   * GenCall kmp$$MODULE$$GenCallPrx
--   * MasterDatainstallMasterData4Glo$$MODULE$$
--     templateDir               
--   prefix for type names
--     typePrefix                T
--   suffix for type names
--     typeSuffix                
--   name of the utility packaged referenced by the generated packages
--     utilPackage               tc_util
-- .
-- ===========================================================================

-- Constants for telegram types
TLG_SalesOrdRcv                  CONSTANT tc_util.TTlgType := 'SalesOrdRcv';
LEN_SalesOrdRcv                  CONSTANT INTEGER            := 4221;
TLG_CoilReturnRcv                CONSTANT tc_util.TTlgType := 'CoilReturnRcv';
LEN_CoilReturnRcv                CONSTANT INTEGER            := 2274;
TLG_LocationChangeRcv            CONSTANT tc_util.TTlgType := 'LocationChangeRcv';
LEN_LocationChangeRcv            CONSTANT INTEGER            := 2040;
TLG_SOAssignRcv                  CONSTANT tc_util.TTlgType := 'SOAssignRcv';
LEN_SOAssignRcv                  CONSTANT INTEGER            := 2040;
TLG_PrintRequestRcv              CONSTANT tc_util.TTlgType := 'PrintRequestRcv';
LEN_PrintRequestRcv              CONSTANT INTEGER            := 2040;
TLG_StockOwnerChgRcv             CONSTANT tc_util.TTlgType := 'StockOwnerChgRcv';
LEN_StockOwnerChgRcv             CONSTANT INTEGER            := 2040;
TLG_CoilLoadStatusRcv            CONSTANT tc_util.TTlgType := 'CoilLoadStatusRcv';
LEN_CoilLoadStatusRcv            CONSTANT INTEGER            := 2040;
TLG_CoilShipmentRcv              CONSTANT tc_util.TTlgType := 'CoilShipmentRcv';
LEN_CoilShipmentRcv              CONSTANT INTEGER            := 2040;
TLG_CoilStatusSnd                CONSTANT tc_util.TTlgType := 'CoilStatusSnd';
LEN_CoilStatusSnd                CONSTANT INTEGER            := 2450;
TLG_MatAnnounceRcv               CONSTANT tc_util.TTlgType := 'MatAnnounceRcv';
LEN_MatAnnounceRcv               CONSTANT INTEGER            := 2784;

vgBuf_ tc_csvbuf3.TBuffer;

-- =========================================================================
-- <TEMPLATE>
-- !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
-- !!! Start of the template code which is used by tamgen for better performance   !!!
-- !!! This template will be copied into the generated PLSQL code for the messages !!!
-- !!! It seems that local procedures are 2-3 times faster than calling methods in !!!
-- !!! other packages.                                                             !!!
-- !!! This is against writing good code, but performance has a higher priority.   !!!
-- !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
-- <NAME>tc_csvbuf3.sps.template</NAME>
-- <CODE>
-- =========================================================================
--
-- PROCEDURE:   updateNLSNumericCharacters
--
-- DESCRIPTION: Updates the NLS settings for decimal delimiter.
--
-- HISTORY:     tgx 01.06.2017 created
--
--
-- ===========================================================================
procedure updateNLSNumericCharacters;

-- =========================================================================
--
-- PROCEDURE:   setNumFmt
--
-- DESCRIPTION: Updates the format for numbers
--
-- HISTORY:     tgx 01.06.2017 created
--
-- ===========================================================================
procedure setNumFmt(
  fmt in varchar2
);

-- =========================================================================
--
-- PROCEDURE:   setDtFmt
--
-- DESCRIPTION: Updates the format for dates
--
-- HISTORY:     tgx 01.06.2017 created
--
-- ===========================================================================
procedure setDtFmt(
  fmt in varchar2
);

-- =========================================================================
--
-- PROCEDURE:   setForceEncRules
--
-- DESCRIPTION: Updates the format settings
--
-- HISTORY:     tgx 01.06.2017 created
--
-- ===========================================================================
procedure setForceEncRules(
  flag in boolean
);
-- </CODE>
-- </TEMPLATE>
-- =========================================================================
-- =========================================================================


-- ===========================================================================
-- PROCEDURE:   isTlgDefined
-- DESCRIPTION: Returns true if the Tlg is defined in this module.
-- ===========================================================================
FUNCTION isTlgDefined(
  pi_Name IN VARCHAR2
)
RETURN BOOLEAN
;

-- ===========================================================================
-- PROCEDURE:   getPackageModule
-- DESCRIPTION: Returns the module name of this package.
-- ===========================================================================
FUNCTION getPackageModule RETURN VARCHAR2;

-- ===========================================================================
-- PROCEDURE:   getTypePrefix
-- DESCRIPTION: Returns the type prefix.
-- ===========================================================================
FUNCTION getTypePrefix RETURN VARCHAR2;

-- ===========================================================================
-- PROCEDURE:   getTypeSuffix
-- DESCRIPTION: Returns the type suffix.
-- ===========================================================================
FUNCTION getTypeSuffix RETURN VARCHAR2;

-- ===========================================================================
-- PROCEDURE:   isPayloadTypeClob
-- DESCRIPTION: Returns
-- ===========================================================================
--     FALSE - tc_csvBuf  (payload is generated for VARCHAR2),
--     TRUE  - tc_csvBuf2 (payload is generated for CLOB),
--     NULL  - tc_csvBuf3 (payload is generated for CLOB / fast load).
-- ===========================================================================
FUNCTION isPayloadTypeClob RETURN BOOLEAN;

-- ===========================================================================
-- PROCEDURE:   getTDLVersion
-- DESCRIPTION: Returns the version of the used XTDL file.
-- ===========================================================================
FUNCTION getTDLVersion RETURN VARCHAR2;

PROCEDURE init;

-- ===========================================================================
-- start user type: Header
TYPE THeader IS RECORD
(
  TLGNAME VARCHAR2(30),
  TLGID VARCHAR2(255),
  DATESEND VARCHAR2(10),
  TIMESEND VARCHAR2(8),
  SENDER VARCHAR2(10),
  RECEIVER VARCHAR2(10),
  TLGNAMEREF VARCHAR2(30),
  TLGIDREF VARCHAR2(255),
  STATUS VARCHAR2(3),
  ERRORID VARCHAR2(25),
  ERRINFO VARCHAR2(255),
  FREEUSE1 VARCHAR2(80),
  FREEUSE2 VARCHAR2(80),
  FREEUSE3 VARCHAR2(80),
  FREEUSE4 VARCHAR2(80),
  FREEUSE5 VARCHAR2(80),
  XCONTROLID NUMBER
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY THeader,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN THeader,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: Header
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSalesOrdText
TYPE TZSalesOrdText IS RECORD
(
  VBELN VARCHAR2(10),
  TEXTOBJECT VARCHAR2(10),
  TEXTNAME VARCHAR2(70),
  TEXTID VARCHAR2(10),
  TEXTLANGUAGE VARCHAR2(2),
  TEXTFORMAT VARCHAR2(3),
  TEXTLINE VARCHAR2(132)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSalesOrdText,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSalesOrdText,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSalesOrdText
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSalesOrdChar
TYPE TZSalesOrdChar IS RECORD
(
  VBELN VARCHAR2(10),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(200),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSalesOrdChar,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSalesOrdChar,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSalesOrdChar
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSOIText
TYPE TZSOIText IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  TEXTOBJECT VARCHAR2(10),
  TEXTNAME VARCHAR2(70),
  TEXTID VARCHAR2(10),
  TEXTLANGUAGE VARCHAR2(2),
  TEXTFORMAT VARCHAR2(3),
  TEXTLINE VARCHAR2(132)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSOIText,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSOIText,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSOIText
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSOIScheduleText
TYPE TZSOIScheduleText IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  UPOSNR VARCHAR2(8),
  TEXTOBJECT VARCHAR2(10),
  TEXTNAME VARCHAR2(70),
  TEXTID VARCHAR2(10),
  TEXTLANGUAGE VARCHAR2(2),
  TEXTFORMAT VARCHAR2(3),
  TEXTLINE VARCHAR2(132)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSOIScheduleText,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSOIScheduleText,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSOIScheduleText
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSOIScheduleChar
TYPE TZSOIScheduleChar IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  UPOSNR VARCHAR2(8),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(200),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSOIScheduleChar,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSOIScheduleChar,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSOIScheduleChar
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSOISchedule
TYPE TZSOIScheduleCharArr IS TABLE OF TZSOIScheduleChar INDEX BY BINARY_INTEGER;
TYPE TZSOIScheduleTextArr IS TABLE OF TZSOIScheduleText INDEX BY BINARY_INTEGER;
TYPE TZSOISchedule IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  UPOSNR VARCHAR2(8),
  EDATU VARCHAR2(10),
  WMENG NUMBER,
  CountSOIScheduleChar INT,
  SOIScheduleChar TZSOIScheduleCharArr,
  CountSOIScheduleText INT,
  SOIScheduleText TZSOIScheduleTextArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSOISchedule,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSOISchedule,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSOISchedule
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSOIAnalysisElem
TYPE TZSOIAnalysisElem IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  QUALIFIER VARCHAR2(3),
  -- Original name: ELEMENT
  vElement VARCHAR2(30),
  VALMAX NUMBER,
  VALAIM NUMBER,
  VALMIN NUMBER
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSOIAnalysisElem,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSOIAnalysisElem,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSOIAnalysisElem
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSOIMechanPropChar
TYPE TZSOIMechanPropChar IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  TESTNAME VARCHAR2(70),
  VARIANTID NUMBER,
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(200),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSOIMechanPropChar,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSOIMechanPropChar,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSOIMechanPropChar
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSOIMechanProp
TYPE TZSOIMechanPropCharArr IS TABLE OF TZSOIMechanPropChar INDEX BY BINARY_INTEGER;
TYPE TZSOIMechanProp IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  TESTNAME VARCHAR2(70),
  VARIANTID NUMBER,
  CountSOIMechanPropChar INT,
  SOIMechanPropChar TZSOIMechanPropCharArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSOIMechanProp,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSOIMechanProp,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSOIMechanProp
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSalesOrdItemChar
TYPE TZSalesOrdItemChar IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(200),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSalesOrdItemChar,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSalesOrdItemChar,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSalesOrdItemChar
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSalesOrdItem
TYPE TZSalesOrdItemCharArr IS TABLE OF TZSalesOrdItemChar INDEX BY BINARY_INTEGER;
TYPE TZSOIMechanPropArr IS TABLE OF TZSOIMechanProp INDEX BY BINARY_INTEGER;
TYPE TZSOIAnalysisElemArr IS TABLE OF TZSOIAnalysisElem INDEX BY BINARY_INTEGER;
TYPE TZSOIScheduleArr IS TABLE OF TZSOISchedule INDEX BY BINARY_INTEGER;
TYPE TZSOITextArr IS TABLE OF TZSOIText INDEX BY BINARY_INTEGER;
TYPE TZSalesOrdItem IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  ERDAT VARCHAR2(10),
  ERZET VARCHAR2(8),
  USERNAME VARCHAR2(12),
  UDATE VARCHAR2(10),
  UTIME VARCHAR2(8),
  MATNR VARCHAR2(18),
  CLASS VARCHAR2(20),
  MENG NUMBER,
  EDATU VARCHAR2(10),
  WMENG NUMBER,
  UNTTO NUMBER,
  UEBTO NUMBER,
  ISOCODE VARCHAR2(20),
  CUOBJ VARCHAR2(10),
  ABGRU VARCHAR2(2),
  PZSP VARCHAR2(1),
  ROUTE VARCHAR2(20),
  -- Original name: Function
  vFunction VARCHAR2(1),
  CountSalesOrdItemChars INT,
  SalesOrdItemChars TZSalesOrdItemCharArr,
  CountSOIMechanProp INT,
  SOIMechanProp TZSOIMechanPropArr,
  CountSOIAnalysisElem INT,
  SOIAnalysisElem TZSOIAnalysisElemArr,
  CountSOISchedule INT,
  SOISchedule TZSOIScheduleArr,
  CountSOIText INT,
  SOIText TZSOITextArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSalesOrdItem,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSalesOrdItem,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSalesOrdItem
-- ===========================================================================

-- ===========================================================================
-- start user type: ZSalesOrder
TYPE TZSalesOrdItemArr IS TABLE OF TZSalesOrdItem INDEX BY BINARY_INTEGER;
TYPE TZSalesOrdCharArr IS TABLE OF TZSalesOrdChar INDEX BY BINARY_INTEGER;
TYPE TZSalesOrdTextArr IS TABLE OF TZSalesOrdText INDEX BY BINARY_INTEGER;
TYPE TZSalesOrder IS RECORD
(
  VBELN VARCHAR2(10),
  VBTYP VARCHAR2(2),
  AUART VARCHAR2(4),
  ERNAM VARCHAR2(12),
  ERDAT VARCHAR2(10),
  AEDAT VARCHAR2(10),
  SPART VARCHAR2(40),
  VKBUR VARCHAR2(40),
  VSBED VARCHAR2(40),
  KUNNR VARCHAR2(10),
  VDATU VARCHAR2(10),
  GUEEN VARCHAR2(10),
  -- Original name: Function
  vFunction VARCHAR2(1),
  CountSalesOrdItem INT,
  SalesOrdItem TZSalesOrdItemArr,
  CountSalesOrdChar INT,
  SalesOrdChar TZSalesOrdCharArr,
  CountSalesOrdText INT,
  SalesOrdText TZSalesOrdTextArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZSalesOrder,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZSalesOrder,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZSalesOrder
-- ===========================================================================

-- ===========================================================================
-- start user type: ZMatAnalysis
TYPE TZMatAnalysis IS RECORD
(
  MATERIAL VARCHAR2(18),
  BATCH VARCHAR2(10),
  PLANT VARCHAR2(4),
  -- Original name: ELEMENT
  vElement VARCHAR2(30),
  VALMAX NUMBER,
  VALAIM NUMBER,
  VALMIN NUMBER,
  VALAVG NUMBER
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZMatAnalysis,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZMatAnalysis,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZMatAnalysis
-- ===========================================================================

-- ===========================================================================
-- start user type: ZDefect
TYPE TZDefect IS RECORD
(
  MATERIAL VARCHAR2(18),
  BATCH VARCHAR2(10),
  PLANT VARCHAR2(4),
  COUNT_DEFECT NUMBER,
  FEKAT VARCHAR2(1),
  FEGRP VARCHAR2(8),
  FECOD VARCHAR2(4),
  DEFECTVAL VARCHAR2(4),
  XPOS_START NUMBER,
  XPOS_END NUMBER,
  YPOS_START NUMBER,
  YPOS_END NUMBER,
  REMARK VARCHAR2(250)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZDefect,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZDefect,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZDefect
-- ===========================================================================

-- ===========================================================================
-- start user type: ZMatBatchChar
TYPE TZMatBatchChar IS RECORD
(
  MATERIAL VARCHAR2(18),
  BATCH VARCHAR2(10),
  DELIVERYNUMBER VARCHAR2(10),
  DELIVERYITEM VARCHAR2(6),
  PLANT VARCHAR2(4),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZMatBatchChar,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZMatBatchChar,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZMatBatchChar
-- ===========================================================================

-- ===========================================================================
-- start user type: ZMatAnnounceItem
TYPE TZMatAnnounceItem IS RECORD
(
  MOVE_TYPE VARCHAR2(3),
  MATERIAL VARCHAR2(18),
  BATCH VARCHAR2(10),
  PLANT VARCHAR2(4),
  STGE_LOC VARCHAR2(4),
  STCK_TYPE VARCHAR2(1),
  SPEC_STOCK VARCHAR2(1),
  MATERIAL_TYPE VARCHAR2(4),
  CUSTOMER VARCHAR2(10),
  SALES_ORDER VARCHAR2(10),
  SALES_ORDER_ITEM VARCHAR2(6),
  VENDOR VARCHAR2(10),
  PURCH_ORDER_NUMBER VARCHAR2(10),
  PURCH_ORDER_ITEM VARCHAR2(6),
  QUANTITY NUMBER,
  BASE_UOM VARCHAR2(20),
  SHIPPING_DATE VARCHAR2(10),
  SHIPPING_TIME VARCHAR2(8),
  PLANNED_ARRIVAL_DATE VARCHAR2(10),
  DELIVERYNUMBER VARCHAR2(10),
  DELIVERYITEM VARCHAR2(6),
  ORDER_NUMBER VARCHAR2(12),
  OPERATION_NUMBER VARCHAR2(4),
  MEANSOFTRANSPORT VARCHAR2(20),
  MEANSOFTRANSPTYPE VARCHAR2(12),
  PSIFIELD VARCHAR2(20),
  PSIROW VARCHAR2(10),
  PSISLOT VARCHAR2(10),
  PSILAYERNR NUMBER,
  PSILAYERFROMBOTTOM NUMBER
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZMatAnnounceItem,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZMatAnnounceItem,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZMatAnnounceItem
-- ===========================================================================

-- ===========================================================================
-- start user type: ZBatchChar
TYPE TZBatchChar IS RECORD
(
  MATERIAL VARCHAR2(18),
  BATCH VARCHAR2(10),
  PLANT VARCHAR2(4),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(200),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZBatchChar,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZBatchChar,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZBatchChar
-- ===========================================================================

-- ===========================================================================
-- start user type: ZGMItem
TYPE TZGMItem IS RECORD
(
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  STGE_LOC VARCHAR2(4),
  BATCH VARCHAR2(10),
  MOVE_TYPE VARCHAR2(3),
  STCK_TYPE VARCHAR2(1),
  SPEC_STOCK VARCHAR2(1),
  VENDOR VARCHAR2(10),
  CUSTOMER VARCHAR2(10),
  SALES_ORD VARCHAR2(10),
  S_ORD_ITEM VARCHAR2(6),
  VAL_TYPE VARCHAR2(10),
  PO_NUMBER VARCHAR2(10),
  PO_ITEM VARCHAR2(6),
  NO_MORE_GR VARCHAR2(1),
  ITEM_TEXT VARCHAR2(50),
  COSTCENTER VARCHAR2(10),
  ORDERID VARCHAR2(12),
  RESERV_NO VARCHAR2(10),
  RES_ITEM VARCHAR2(4),
  MOVE_MAT VARCHAR2(18),
  MOVE_PLANT VARCHAR2(4),
  MOVE_STLOC VARCHAR2(4),
  MOVE_BATCH VARCHAR2(10),
  MOVE_VAL_TYPE VARCHAR2(10),
  MVT_IND VARCHAR2(1),
  MOVE_REAS VARCHAR2(4),
  REF_DATE VARCHAR2(10),
  ACTIVITY VARCHAR2(4),
  PROD_DATE VARCHAR2(10),
  DELIV_NUMB_TO_SEARCH VARCHAR2(10),
  DELIV_ITEM_TO_SEARCH VARCHAR2(6),
  VENDRBATCH VARCHAR2(15),
  SU_PL_STCK_1 NUMBER,
  ST_UN_QTYY_1_ISO VARCHAR2(3),
  LINE_ID VARCHAR2(10),
  QUANTITY NUMBER,
  BASE_UOM VARCHAR2(20),
  BOLNR VARCHAR2(18)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZGMItem,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZGMItem,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZGMItem
-- ===========================================================================

-- ===========================================================================
-- start user type: ZDefectChars
TYPE TZDefectChars IS RECORD
(
  MATERIAL VARCHAR2(18),
  BATCH VARCHAR2(10),
  PLANT VARCHAR2(4),
  COUNT_DEFECT NUMBER,
  FEKAT VARCHAR2(1),
  FEGRP VARCHAR2(8),
  FECOD VARCHAR2(4),
  DEFECTVAL VARCHAR2(4),
  XPOS_START NUMBER,
  XPOS_END NUMBER,
  YPOS_START NUMBER,
  YPOS_END NUMBER,
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  REMARK VARCHAR2(250)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZDefectChars,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZDefectChars,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZDefectChars
-- ===========================================================================

-- ===========================================================================
-- start user type: ZDefectRcv
TYPE TZDefectCharsArr IS TABLE OF TZDefectChars INDEX BY BINARY_INTEGER;
TYPE TZDefectRcv IS RECORD
(
  MATERIAL VARCHAR2(18),
  BATCH VARCHAR2(10),
  PLANT VARCHAR2(4),
  COUNT_DEFECT NUMBER,
  FEKAT VARCHAR2(1),
  FEGRP VARCHAR2(8),
  FECOD VARCHAR2(4),
  DEFECTVAL VARCHAR2(4),
  XPOS_START NUMBER,
  XPOS_END NUMBER,
  YPOS_START NUMBER,
  YPOS_END NUMBER,
  REMARK VARCHAR2(250),
  CountDefectChars INT,
  DefectChars TZDefectCharsArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TZDefectRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TZDefectRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

-- end user type: ZDefectRcv
-- ===========================================================================

TYPE TZSalesOrderArr IS TABLE OF TZSalesOrder INDEX BY BINARY_INTEGER;
TYPE TZMatAnnounceItemArr IS TABLE OF TZMatAnnounceItem INDEX BY BINARY_INTEGER;
TYPE TZMatBatchCharArr IS TABLE OF TZMatBatchChar INDEX BY BINARY_INTEGER;
TYPE TZDefectArr IS TABLE OF TZDefect INDEX BY BINARY_INTEGER;
TYPE TZMatAnalysisArr IS TABLE OF TZMatAnalysis INDEX BY BINARY_INTEGER;
TYPE TZGMItemArr IS TABLE OF TZGMItem INDEX BY BINARY_INTEGER;
TYPE TZBatchCharArr IS TABLE OF TZBatchChar INDEX BY BINARY_INTEGER;
TYPE TZDefectRcvArr IS TABLE OF TZDefectRcv INDEX BY BINARY_INTEGER;
-- ===========================================================================
-- start message: SalesOrdRcv
TYPE TSalesOrdRcv IS RECORD
(
  Header THeader,
  CountSalesOrder INT,
  SalesOrder TZSalesOrderArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TSalesOrdRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TSalesOrdRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TSalesOrdRcv,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TSalesOrdRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgSalesOrdRcv TSalesOrdRcv;
-- end message: SalesOrdRcv
-- ===========================================================================

-- ===========================================================================
-- start message: CoilReturnRcv
TYPE TCoilReturnRcv IS RECORD
(
  Header THeader,
  CountAnnounceItems INT,
  AnnounceItems TZMatAnnounceItemArr,
  CountMatBatchChars INT,
  MatBatchChars TZMatBatchCharArr,
  CountDefects INT,
  Defects TZDefectArr,
  CountMatAnalysis INT,
  MatAnalysis TZMatAnalysisArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TCoilReturnRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TCoilReturnRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TCoilReturnRcv,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TCoilReturnRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgCoilReturnRcv TCoilReturnRcv;
-- end message: CoilReturnRcv
-- ===========================================================================

-- ===========================================================================
-- start message: LocationChangeRcv
TYPE TLocationChangeRcv IS RECORD
(
  Header THeader,
  CountGMItems INT,
  GMItems TZGMItemArr,
  CountBatchChars INT,
  BatchChars TZBatchCharArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TLocationChangeRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TLocationChangeRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TLocationChangeRcv,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TLocationChangeRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgLocationChangeRcv TLocationChangeRcv;
-- end message: LocationChangeRcv
-- ===========================================================================

-- ===========================================================================
-- start message: SOAssignRcv
TYPE TSOAssignRcv IS RECORD
(
  Header THeader,
  CountGMItems INT,
  GMItems TZGMItemArr,
  CountBatchChars INT,
  BatchChars TZBatchCharArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TSOAssignRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TSOAssignRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TSOAssignRcv,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TSOAssignRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgSOAssignRcv TSOAssignRcv;
-- end message: SOAssignRcv
-- ===========================================================================

-- ===========================================================================
-- start message: PrintRequestRcv
TYPE TPrintRequestRcv IS RECORD
(
  Header THeader,
  CountGMItems INT,
  GMItems TZGMItemArr,
  CountBatchChars INT,
  BatchChars TZBatchCharArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TPrintRequestRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TPrintRequestRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TPrintRequestRcv,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TPrintRequestRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgPrintRequestRcv TPrintRequestRcv;
-- end message: PrintRequestRcv
-- ===========================================================================

-- ===========================================================================
-- start message: StockOwnerChgRcv
TYPE TStockOwnerChgRcv IS RECORD
(
  Header THeader,
  CountGMItems INT,
  GMItems TZGMItemArr,
  CountBatchChars INT,
  BatchChars TZBatchCharArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TStockOwnerChgRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TStockOwnerChgRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TStockOwnerChgRcv,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TStockOwnerChgRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgStockOwnerChgRcv TStockOwnerChgRcv;
-- end message: StockOwnerChgRcv
-- ===========================================================================

-- ===========================================================================
-- start message: CoilLoadStatusRcv
TYPE TCoilLoadStatusRcv IS RECORD
(
  Header THeader,
  CountGMItems INT,
  GMItems TZGMItemArr,
  CountBatchChars INT,
  BatchChars TZBatchCharArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TCoilLoadStatusRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TCoilLoadStatusRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TCoilLoadStatusRcv,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TCoilLoadStatusRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgCoilLoadStatusRcv TCoilLoadStatusRcv;
-- end message: CoilLoadStatusRcv
-- ===========================================================================

-- ===========================================================================
-- start message: CoilShipmentRcv
TYPE TCoilShipmentRcv IS RECORD
(
  Header THeader,
  CountGMItems INT,
  GMItems TZGMItemArr,
  CountBatchChars INT,
  BatchChars TZBatchCharArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TCoilShipmentRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TCoilShipmentRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TCoilShipmentRcv,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TCoilShipmentRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgCoilShipmentRcv TCoilShipmentRcv;
-- end message: CoilShipmentRcv
-- ===========================================================================

-- ===========================================================================
-- start message: CoilStatusSnd
TYPE TCoilStatusSnd IS RECORD
(
  Header THeader,
  GM_CODE VARCHAR2(10),
  PSTNG_DATE VARCHAR2(10),
  DOC_DATE VARCHAR2(10),
  MATERIALDOCUMENT VARCHAR2(10),
  MATDOCUMENTYEAR VARCHAR2(4),
  CountGMItems INT,
  GMItems TZGMItemArr,
  CountBatchChars INT,
  BatchChars TZBatchCharArr,
  CountDefects INT,
  Defects TZDefectArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TCoilStatusSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TCoilStatusSnd,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TCoilStatusSnd,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TCoilStatusSnd,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgCoilStatusSnd TCoilStatusSnd;
-- end message: CoilStatusSnd
-- ===========================================================================

-- ===========================================================================
-- start message: MatAnnounceRcv
TYPE TMatAnnounceRcv IS RECORD
(
  Header THeader,
  CountAnnounceItems INT,
  AnnounceItems TZMatAnnounceItemArr,
  CountMatBatchChars INT,
  MatBatchChars TZMatBatchCharArr,
  CountDefects INT,
  Defects TZDefectRcvArr,
  CountMatAnalysis INT,
  MatAnalysis TZMatAnalysisArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TMatAnnounceRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TMatAnnounceRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvbuf3.TBuffer,
  pio_rec IN OUT NOCOPY TMatAnnounceRcv,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TMatAnnounceRcv,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgMatAnnounceRcv TMatAnnounceRcv;
-- end message: MatAnnounceRcv
-- ===========================================================================

END;
/
show errors
