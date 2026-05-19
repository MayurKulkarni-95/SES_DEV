CREATE OR REPLACE PACKAGE 
-- (PRJ) last update $Author: mahmed $ $Date:: 2023-06-26 15:29:41 +0530 #$ $Revision: 319 $
-- (STD) last update #Author: NLacoste # #Date:: 2018-09-06 12:07:46 +0200 ## #Revision: 145837 #
kmpDemandCharPrj AS
-- =========================================================================
--
-- Copyright (C) 2015 PSI Metals
--
-- PACKAGE:     kmpDemandCharPrj
--
-- DESCRIPTION: routines for CHAR based structures of DM component.
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------

-- =========================================================================
--
-- FUNCTION:    buildDdObjName4DemandChars
--
-- DESCRIPTION: return DD object name for DEMAND chars
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
FUNCTION buildDdObjName4DemandChars(
  pi_Demand       IN   DEMAND%ROWTYPE
)
RETURN DDONL_OBJ.OBJNAME%TYPE;

-- =========================================================================
--
-- FUNCTION:    buildDdObjName4DemandItemChars
--
-- DESCRIPTION: return DD object name for TAP chars
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
FUNCTION buildDdObjName4DemandItemChars(
  pi_Tap       IN   TAP%ROWTYPE
)
RETURN DDONL_OBJ.OBJNAME%TYPE;

-- =========================================================================
--
-- FUNCTION:    buildDdObjName4DemItemPosChars
--
-- DESCRIPTION: return DD object name for TAUP chars
--
-- HISTORY:     lkaiserova 2016-08-10 created
--
-- =========================================================================
FUNCTION buildDdObjName4DemItemPosChars(
  pi_Taup       IN   TAUP%ROWTYPE
)
RETURN DDONL_OBJ.OBJNAME%TYPE;

-- =========================================================================
--
-- PROCEDURE:   getDemandChars
--
-- DESCRIPTION: return all DEMAND related characteristics defined in DD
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
-- DESCRIPTION: return all TAP related characteristics defined in DD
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
-- DESCRIPTION: return all TAUP related characteristics defined in DD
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
-- FUNCTION:    getDemandChars
--
-- DESCRIPTION: return all DEMAND related characteristics defined in DD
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
FUNCTION getDemandChars (
  pi_orderId          IN            DEMAND.ORDERID%TYPE
 ,pi_DDObjName        IN            DDONL_OBJ.OBJNAME%TYPE := NULL
 ,pi_loadAllNvChars   IN            BOOLEAN  := TRUE
)
RETURN typTGenericChar;

-- =========================================================================
--
-- FUNCTION:    getDemandItemChars
--
-- DESCRIPTION: return all TAP related characteristics defined in DD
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
FUNCTION getDemandItemChars (
  pi_orderId          IN            TAP.AU_NR%TYPE
 ,pi_version          IN            TAP.TAPVERSION%TYPE
 ,pi_DDObjName        IN            DDONL_OBJ.OBJNAME%TYPE := NULL
 ,pi_loadAllNvChars   IN            BOOLEAN  := TRUE
)
RETURN typTGenericChar;

-- =========================================================================
--
-- FUNCTION:    getDemandItemPosChars
--
-- DESCRIPTION: return all TAUP related characteristics defined in DD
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
FUNCTION getDemandItemPosChars (
  pi_orderId          IN            TAUP.AU_NR%TYPE
 ,pi_version          IN            TAUP.TAPVERSION%TYPE
 ,pi_upos             IN            TAUP.UPOS_NR%TYPE
 ,pi_DDObjName        IN            DDONL_OBJ.OBJNAME%TYPE := NULL
 ,pi_loadAllNvChars   IN            BOOLEAN  := TRUE
)
RETURN typTGenericChar;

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
END kmpDemandCharPrj;
/
