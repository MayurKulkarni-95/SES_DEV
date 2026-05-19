CREATE OR REPLACE PACKAGE tlgESMPrx
AS
-- ===========================================================================
-- last update $Author$ $Date::                            $ $Revision$
-- ===========================================================================
-- PACKAGE:     tlgESMPrx
-- .
-- DESCRIPTION: TAM (Telegram Access Model) Library
-- XTDL version: 1.0
-- XTDL comment: 
-- Telegrams exchanged between PSImetals and Esmeralda 
-- .
-- .
-- HISTORY:     Generated with version 5.24.1-metals on Thu Aug 31 09:31:04 CEST 2023
-- .
-- Used tamgen properties (PlSqlGen.XXX) :
--   default length for VARCHAR2, when length = -1 in XTDL
--     defaultVarcharLength      255
--   prefix of the generated dispatch package
--     dispatchPkgPrefix         
--   name of the utility packaged referenced by the generated packages
--     encodingPackage           tc_csvBuf2
--   using of encoding rules set in metadata for CSV buffer format
--     forceEncRules             false
--   automatic generation of identifiers with using the dictionary
--     genAlias4Idents           true
--   generate Arb SPB file
--     genArbSPB                 true
--   generate Arb SPS file
--     genArbSPS                 true
--   automatic generation of identifiers with a maximum length of 30 (variables) or 27 (type names). see genCutMaxLength
--     genCutIdents              true
--   maximum length for automatic generation of identifiers
--     genCutMaxLength           27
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
--     genGenSPB                 true
--   generate Gen SPS file
--     genGenSPS                 true
--   generate Arb SPS file
--     genHandlersPkg            false
--   generate the package trailer
--     genPkgTrailer             true
--   generate nested definitions for arrays of records.
--     genRecordArrays           true
--   generates references for choices to use less memory.
--     genRef4ChoiceElements     false
--   generation of functions for serializing. CSV payload by copy
--     genSerializeFunc          true
--   generation of procedures for serializing. CSV payload by reference
--     genSerializeProc          true
--   which version of TC access should be used. false=V1 value by copy / true=V2 value by reference
--     genTCAccess2              true
--   generate constants for telegramm types
--     genTlgConsts              true
--   prefix of the generated handlers package
--     handlersPkgPrefix         
--   prefix of the generated telegram package
--     pkgPrefix                 tlg
--   suffix of the generated telegram package
--     pkgSuffix                 Prx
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
TLG_ScheduleDataSnd              CONSTANT tc_util.TTlgType := 'ScheduleDataSnd';
LEN_ScheduleDataSnd              CONSTANT INTEGER            := 3681;
TLG_MaterialDataSnd              CONSTANT tc_util.TTlgType := 'MaterialDataSnd';
LEN_MaterialDataSnd              CONSTANT INTEGER            := 3601;
TLG_LineSeqDataToMES             CONSTANT tc_util.TTlgType := 'LineSeqDataToMES';
LEN_LineSeqDataToMES             CONSTANT INTEGER            := 2231;

vgBuf_ tc_csvBuf2.TBuffer;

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
-- start user type: TypeOrderData
TYPE TTypeOrderData IS RECORD
(
  FECSEMCO NUMBER,
  CODPEDID VARCHAR2(10),
  NUMLINPD NUMBER,
  CODCLACA VARCHAR2(8),
  CODNORMA VARCHAR2(20),
  NUMANCHO NUMBER,
  NUMESPES NUMBER,
  CANSOLIC NUMBER,
  CANPRODU NUMBER,
  CANFBPTE NUMBER,
  CANCURSO NUMBER,
  OBSERPAR VARCHAR2(2000),
  PCTEXDEN NUMBER,
  CODSHPTO NUMBER,
  CODSLDTO NUMBER,
  DENCONSI VARCHAR2(255),
  NUMPESMI NUMBER,
  NUMPESMK NUMBER,
  NUMNIVRE NUMBER,
  NUMCALSU NUMBER,
  CODUSOFS VARCHAR2(12),
  FECSEMF2 NUMBER,
  CODASSUP VARCHAR2(3),
  INDXCARB VARCHAR2(1),
  FREETEXT1 VARCHAR2(200),
  FREETEXT2 VARCHAR2(200),
  FREETEXT3 VARCHAR2(200),
  FREETEXT4 VARCHAR2(200),
  FREETEXT5 VARCHAR2(200)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TTypeOrderData,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TTypeOrderData,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeOrderData,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;

-- end user type: TypeOrderData
-- ===========================================================================

-- ===========================================================================
-- start user type: TypeDcpc
TYPE TTypeDcpcRange IS RECORD
(
  Format VARCHAR2(15),
  WidthMin NUMBER,
  WidthMax NUMBER,
  ThicknessMin NUMBER,
  ThicknessMax NUMBER
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TTypeDcpcRange,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TTypeDcpcRange,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeDcpcRange,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;

TYPE TTypeDcpcRangeArr IS TABLE OF TTypeDcpcRange INDEX BY BINARY_INTEGER;
TYPE TTypeDcpc IS RECORD
(
  Family VARCHAR2(20),
  Grade NUMBER,
  Quality VARCHAR2(30),
  CountRange NUMBER,
  Range TTypeDcpcRangeArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TTypeDcpc,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TTypeDcpc,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeDcpc,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;

-- end user type: TypeDcpc
-- ===========================================================================

-- ===========================================================================
-- start user type: TypeMixGrade
TYPE TTypeMixGradeMixGrades IS RECORD
(
  Grade2 NUMBER,
  MixType NUMBER,
  NumCoilsBlock VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TTypeMixGradeMixGrades,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TTypeMixGradeMixGrades,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeMixGradeMixGrades,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;

TYPE TTypeMixGradeMixGradesArr IS TABLE OF TTypeMixGradeMixGrades INDEX BY BINARY_INTEGER;
TYPE TTypeMixGrade IS RECORD
(
  Grade1 NUMBER,
  CountMixGrades NUMBER,
  MixGrades TTypeMixGradeMixGradesArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TTypeMixGrade,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TTypeMixGrade,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeMixGrade,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;

-- end user type: TypeMixGrade
-- ===========================================================================

-- ===========================================================================
-- start user type: TypeMaterialData
TYPE TTypeMaterialData IS RECORD
(
  CODPEDID VARCHAR2(8),
  NUMLINPD NUMBER,
  WIDTH NUMBER,
  THICKNESS NUMBER,
  LENGHT NUMBER,
  WEIGHT NUMBER,
  GRADE NUMBER
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TTypeMaterialData,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TTypeMaterialData,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeMaterialData,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;

-- end user type: TypeMaterialData
-- ===========================================================================

-- ===========================================================================
-- start user type: TypeMatId
TYPE TTypeMatId IS RECORD
(
  GlobalId VARCHAR2(40),
  LocalId VARCHAR2(40),
  InternalId VARCHAR2(40)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TTypeMatId,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TTypeMatId,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeMatId,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;

-- end user type: TypeMatId
-- ===========================================================================

-- ===========================================================================
-- start user type: TypeInputMat
TYPE TTypeInputMat IS RECORD
(
  MatId TTypeMatId,
  LineSequenceID VARCHAR2(40),
  LineSeqPos NUMBER,
  TundishSeqID NUMBER,
  HeatPosition NUMBER,
  OrderNumber VARCHAR2(80),
  POStepID INT,
  ExecutionTime NUMBER,
  Remarks VARCHAR2(512),
  MaterialStatus VARCHAR2(8),
  MaterialType VARCHAR2(8),
  Weight NUMBER,
  Grade VARCHAR2(320),
  SetupTime NUMBER,
  LineIDFurnace VARCHAR2(40)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TTypeInputMat,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TTypeInputMat,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeInputMat,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;

-- end user type: TypeInputMat
-- ===========================================================================

-- ===========================================================================
-- start user type: TypeOutputMat
TYPE TTypeOutputMat IS RECORD
(
  LineSequenceID VARCHAR2(40),
  LineSeqPos NUMBER,
  LineSlabPos NUMBER,
  KOORD1 NUMBER,
  KOORD2 NUMBER,
  KOORD3 NUMBER,
  KOORD4 NUMBER,
  KOORD5 NUMBER,
  OrderNumberOutput VARCHAR2(80),
  POStepIDOutput NUMBER,
  PlannedCoilID VARCHAR2(80),
  MaterialStatus VARCHAR2(8),
  MaterialType VARCHAR2(8),
  DummyCoilFlag VARCHAR2(4),
  Thickness NUMBER,
  Width NUMBER,
  Length NUMBER,
  Weight NUMBER,
  OuterDiam NUMBER,
  Grade VARCHAR2(320)
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TTypeOutputMat,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TTypeOutputMat,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeOutputMat,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;

-- end user type: TypeOutputMat
-- ===========================================================================

TYPE TTypeOrderDataArr IS TABLE OF TTypeOrderData INDEX BY BINARY_INTEGER;
TYPE TTypeDcpcArr IS TABLE OF TTypeDcpc INDEX BY BINARY_INTEGER;
TYPE TTypeMixGradeArr IS TABLE OF TTypeMixGrade INDEX BY BINARY_INTEGER;
TYPE TTypeMaterialDataArr IS TABLE OF TTypeMaterialData INDEX BY BINARY_INTEGER;
TYPE TTypeInputMatArr IS TABLE OF TTypeInputMat INDEX BY BINARY_INTEGER;
TYPE TTypeOutputMatArr IS TABLE OF TTypeOutputMat INDEX BY BINARY_INTEGER;
-- ===========================================================================
-- start message: ScheduleDataSnd
TYPE TScheduleDataSnd IS RECORD
(
  Line VARCHAR2(10),
  CountOrderData NUMBER,
  OrderData TTypeOrderDataArr,
  CountDCPC NUMBER,
  DCPC TTypeDcpcArr,
  CountMixGrade NUMBER,
  MixGrade TTypeMixGradeArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TScheduleDataSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TScheduleDataSnd,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TScheduleDataSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TScheduleDataSnd,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TScheduleDataSnd,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgScheduleDataSnd TScheduleDataSnd;
-- end message: ScheduleDataSnd
-- ===========================================================================

-- ===========================================================================
-- start message: MaterialDataSnd
TYPE TMaterialDataSnd IS RECORD
(
  Line VARCHAR2(10),
  CountOrderData NUMBER,
  OrderData TTypeOrderDataArr,
  CountMaterialData NUMBER,
  MaterialData TTypeMaterialDataArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TMaterialDataSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TMaterialDataSnd,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TMaterialDataSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TMaterialDataSnd,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TMaterialDataSnd,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgMaterialDataSnd TMaterialDataSnd;
-- end message: MaterialDataSnd
-- ===========================================================================

-- ===========================================================================
-- start message: LineSeqDataToMES
TYPE TLineSeqDataToMES IS RECORD
(
  EventTime VARCHAR2(19),
  EventCode VARCHAR2(10),
  LineId VARCHAR2(10),
  LineSequenceId VARCHAR2(20),
  ScheduleType VARCHAR2(1),
  StartDate VARCHAR2(19),
  CountInputMat NUMBER,
  InputMat TTypeInputMatArr,
  CountOutputMat NUMBER,
  OutputMat TTypeOutputMatArr
);

PROCEDURE load(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TLineSeqDataToMES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize(
  pi_rec IN TLineSeqDataToMES,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLineSeqDataToMES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvBuf2.TBuffer
;


PROCEDURE loadGTO(
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pio_rec IN OUT NOCOPY TLineSeqDataToMES,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_loadFromCSV IN BOOLEAN :=true
)
;

PROCEDURE serializeGTO(
  pio_rec IN OUT NOCOPY TLineSeqDataToMES,
  pio_buf IN OUT NOCOPY tc_csvBuf2.TBuffer,
  pi_path IN VARCHAR2 :='',
  pi_index IN PLS_INTEGER :=NULL,
  pi_serializeToCSV IN BOOLEAN :=true
)
;

vgLineSeqDataToMES TLineSeqDataToMES;
-- end message: LineSeqDataToMES
-- ===========================================================================

END;
/
show errors
