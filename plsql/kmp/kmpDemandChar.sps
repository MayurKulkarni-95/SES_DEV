CREATE OR REPLACE PACKAGE 
-- (PRJ) last update $Author: mahmed $ $Date:: 2023-06-26 15:29:41 +0530 #$ $Revision: 319 $
-- (STD) last update #Author: NLacoste # #Date:: 2018-09-06 12:07:46 +0200 ## #Revision: 145837 #
kmpDemandChar AS
-- =========================================================================
--
-- Copyright (C) 2015 PSI Metals
--
-- PACKAGE:     kmpDemandChar
--
-- DESCRIPTION: routines for CHAR based structures of DM component.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================

-- global constants
-- ----------------

-- constant for base name for PO characteristics
DEMANDCHARS_BASENAME             CONSTANT VARCHAR( 20) := 'DEMANDCHARS';
DEMANDITEMCHARS_BASENAME         CONSTANT VARCHAR( 20) := 'DEMANDITEMCHARS';
DEMANDITEMPOSCHARS_BASENAME      CONSTANT VARCHAR( 20) := 'DEMANDITEMPOSCHARS';

-- global types
-- ------------

-- global variables
-- -----------------

-- =========================================================================
--
-- PROCEDURE:   getDemandNVChars
--
-- DESCRIPTION: return all DEMAND related characteristics from table DemandChar.
--
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE getDemandNVChars (
  pi_orderId    IN            DEMAND.ORDERID%TYPE
 ,po_CharCont      OUT NOCOPY gloDefDD.typRecGenCharContainer
 ,pi_tCharNames IN            TypTString := TypTString()
);

-- =========================================================================
--
-- PROCEDURE:   getDemandItemNVChars
--
-- DESCRIPTION: return all TAP related characteristics from table DemandItemChar.
--
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE getDemandItemNVChars (
  pi_orderId    IN            TAP.AU_NR%TYPE
 ,pi_version    IN            TAP.TAPVERSION%TYPE
 ,po_CharCont      OUT NOCOPY gloDefDD.typRecGenCharContainer
 ,pi_tCharNames IN            TypTString := TypTString()
);

-- =========================================================================
--
-- PROCEDURE:   getDemandItemPosNVChars
--
-- DESCRIPTION: return all TAUP related characteristics from table DemandItemPosChar.
--
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE getDemandItemPosNVChars (
  pi_orderId    IN            TAUP.AU_NR%TYPE
 ,pi_version    IN            TAUP.TAPVERSION%TYPE
 ,pi_upos       IN            TAUP.UPOS_NR%TYPE
 ,po_CharCont      OUT NOCOPY gloDefDD.typRecGenCharContainer
 ,pi_tCharNames IN            TypTString := TypTString()
);

-- =========================================================================
--
-- PROCEDURE:   getDemandChars
--
-- DESCRIPTION: return all PO related characteristics defined in DD
--              for the specified DEMAND.
--
--              If a DD object is given as parameter, it will be used. Otherwise, 
--              the DD object will be determine in 
--              kmpDemandCharPrj.buildDdObjName4DemandChars. If no DD object 
--              could be determined, the default one (DEMANDCHARS_BASENAME) will
--              be used.
--
--              The parameter pi_loadAllNvChars allows loading all name-value
--              characteristics defined for the given demand in the DEMANDCHAR 
--              table. By setting the parameter to FALSE, only the characteristics 
--              defined in the DD object will get loaded.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE getDemandChars (
  pi_orderId          IN            DEMAND.ORDERID%TYPE
 ,po_CharCont            OUT NOCOPY gloDefDD.typRecGenCharContainer
 ,pi_DDObjName        IN            DDONL_OBJ.OBJNAME%TYPE := NULL
 ,pi_loadAllNvChars   IN            BOOLEAN  := TRUE
);

-- =========================================================================
--
-- PROCEDURE:   getDemandItemChars
--
-- DESCRIPTION: return all PO related characteristics defined in DD
--              for the specified TAP.
--
--              If a DD object is given as parameter, it will be used. Otherwise, 
--              the DD object will be determine in 
--              kmpDemandCharPrj.buildDdObjName4DemandItemChars. If no DD object 
--              could be determined, the default one (DEMANDITEMCHARS_BASENAME) 
--              will be used.
--
--              The parameter pi_loadAllNvChars allows loading all name-value
--              characteristics defined for the given demand item in the 
--              DEMANDITEMCHAR table. By setting the parameter to FALSE, only 
--              the characteristics defined in the DD object will get loaded.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE getDemandItemChars (
  pi_orderId          IN            TAP.AU_NR%TYPE
 ,pi_version          IN            TAP.TAPVERSION%TYPE
 ,po_CharCont            OUT NOCOPY gloDefDD.typRecGenCharContainer
 ,pi_DDObjName        IN            DDONL_OBJ.OBJNAME%TYPE := NULL
 ,pi_loadAllNvChars   IN            BOOLEAN  := TRUE
);

-- =========================================================================
--
-- PROCEDURE:   getDemandItemPosChars
--
-- DESCRIPTION: return all PO related characteristics defined in DD
--              for the specified TAUP.
--
--              If a DD object is given as parameter, it will be used. Otherwise, 
--              the DD object will be determine in 
--              kmpDemandCharPrj.buildDdObjName4DemandItemPosChars. If no DD object 
--              could be determined, the default one (DEMANDITEMPOSCHARS_BASENAME) 
--              will be used.
--
--              The parameter pi_loadAllNvChars allows loading all name-value
--              characteristics defined for the given demand item pos in the 
--              DEMANDITEMPOSCHAR table. By setting the parameter to FALSE, only 
--              the characteristics defined in the DD object will get loaded.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE getDemandItemPosChars (
  pi_orderId          IN            TAUP.AU_NR%TYPE
 ,pi_version          IN            TAUP.TAPVERSION%TYPE
 ,pi_upos             IN            TAUP.UPOS_NR%TYPE
 ,po_CharCont            OUT NOCOPY gloDefDD.typRecGenCharContainer
 ,pi_DDObjName        IN            DDONL_OBJ.OBJNAME%TYPE := NULL
 ,pi_loadAllNvChars   IN            BOOLEAN  := TRUE
);

-- =========================================================================
--
-- PROCEDURE:   splitDemandChars
--
-- DESCRIPTION: copies PPAR data into table DEMANDCHAR for all attributes which
--              specify 'DEMANDCHAR' by PPAR.DDOBJNAMETAR. The attribute
--              within table DEMAND is specified by PPAR.DDATTRNAMETAR.
--              Attributes to be stored in any other table then DEMAND will be
--              not handled.
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     lkaiserova 2016.08.10 created
--
-- =========================================================================
PROCEDURE splitDemandChars(
  pio_CharCont          IN OUT NOCOPY gloDefDD.typRecGenCharContainer
 ,pio_Demand            IN OUT DEMAND%ROWTYPE
 ,po_DemandNvCharCont      OUT NOCOPY gloDefDD.typRecGenCharContainer
);

-- =========================================================================
--
-- PROCEDURE:   splitDemandItemChars
--
-- DESCRIPTION: copies PPAR data into table DEMANDITEMCHAR for all attributes 
--              which specify 'DEMANDITEMCHAR' by PPAR.DDOBJNAMETAR. The attribute
--              within table TAP is specified by PPAR.DDATTRNAMETAR.
--              Attributes to be stored in any other table then TAP will be
--              not handled.
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     lkaiserova 2016.08.10 created
--
-- =========================================================================
PROCEDURE splitDemandItemChars(
  pio_CharCont          IN OUT NOCOPY gloDefDD.typRecGenCharContainer
 ,pio_Tap               IN OUT TAP%ROWTYPE
 ,po_TapNvCharCont         OUT NOCOPY gloDefDD.typRecGenCharContainer
);

-- =========================================================================
--
-- PROCEDURE:   splitDemandItemPosChars
--
-- DESCRIPTION: copies PPAR data into table DEMANDITEMPOSCHAR for all attributes 
--              which specify 'DEMANDITEMPOSCHAR' by PPAR.DDOBJNAMETAR. The attribute
--              within table TAUP is specified by PPAR.DDATTRNAMETAR.
--              Attributes to be stored in any other table then TAUP will be
--              not handled.
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     lkaiserova 2016.08.10 created
--
-- =========================================================================
PROCEDURE splitDemandItemPosChars(
  pio_CharCont          IN OUT NOCOPY gloDefDD.typRecGenCharContainer
 ,pio_Taup              IN OUT TAUP%ROWTYPE
 ,po_TaupNvCharCont        OUT NOCOPY gloDefDD.typRecGenCharContainer
);

-- =========================================================================
--
-- PROCEDURE:   saveDemandChars
--
-- DESCRIPTION: Save the given DEMAND related characteristics.
--              (see also getDemandChars).
--
--              If a DD object is given as parameter, it will be used. Otherwise, 
--              the DD object will be determine in 
--              kmpDemandCharPrj.buildDdObjName4DemandChars. If no DD object 
--              could be determined, the default one (DEMANDCHARS_BASENAME) will
--              be used.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE saveDemandChars (
  pi_orderId   IN     DEMAND.ORDERID%TYPE
 ,pi_tChar     IN     TypTGenericChar       -- contains all CHARS, but only changed ones are saved
 ,pi_DDObjName IN     DDONL_OBJ.OBJNAME%TYPE := NULL
);

-- =========================================================================
--
-- PROCEDURE:   saveDemandItemChars
--
-- DESCRIPTION: Save the given TAP related characteristics.
--              (see also getDemandItemChars).
--
--              If a DD object is given as parameter, it will be used. Otherwise, 
--              the DD object will be determine in 
--              kmpDemandCharPrj.buildDdObjName4DemandItemChars. If no DD object 
--              could be determined, the default one (DEMANDITEMCHARS_BASENAME) 
--              will be used.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE saveDemandItemChars (
  pi_orderId   IN     TAP.AU_NR%TYPE
 ,pi_version   IN     TAP.TAPVERSION%TYPE
 ,pi_tChar     IN     TypTGenericChar       -- contains all CHARS, but only changed ones are saved
 ,pi_DDObjName IN     DDONL_OBJ.OBJNAME%TYPE := NULL
);

-- =========================================================================
--
-- PROCEDURE:   saveDemandItemPosChars
--
-- DESCRIPTION: Save the given TAUP related characteristics.
--              (see also getDemandItemPosChars).
--
--              If a DD object is given as parameter, it will be used. Otherwise, 
--              the DD object will be determine in 
--              kmpDemandCharPrj.buildDdObjName4DemandItemPosChars. If no DD object 
--              could be determined, the default one (DEMANDITEMPOSCHARS_BASENAME) 
--              will be used.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
PROCEDURE saveDemandItemPosChars (
  pi_orderId   IN     TAUP.AU_NR%TYPE
 ,pi_version   IN     TAUP.TAPVERSION%TYPE
 ,pi_upos      IN     TAUP.UPOS_NR%TYPE
 ,pi_tChar     IN     TypTGenericChar       -- contains all CHARS, but only changed ones are saved
 ,pi_DDObjName IN     DDONL_OBJ.OBJNAME%TYPE := NULL
);

-- =========================================================================
END kmpDemandChar;
/
