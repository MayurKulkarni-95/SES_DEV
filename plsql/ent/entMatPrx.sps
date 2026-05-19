create or replace PACKAGE entMatPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     entMatPrx
--
-- DESCRIPTION:
--
-- HISTORY:     MAH 2023-06-08 created
--
-- last update $Author: msarkar $ $Date:: 2025-04-17 20:17:03 +0530 #$ $Revision: 19427 $
--
-- ===========================================================================

-- global constants
-- ----------------
PRODUCTION_STATUS_ACCEPTED		CONSTANT	VARCHAR2(1) := 'A';
PRODUCTION_STATUS_PENDING			CONSTANT	VARCHAR2(1) := 'P';
PRODUCTION_STATUS_UNALLOCATED	CONSTANT	VARCHAR2(1) := 'J';
PRODUCTION_STATUS_SCRAP				CONSTANT	VARCHAR2(1) := 'X';
PRODUCTION_STATUS_FURNACE			CONSTANT	VARCHAR2(1) := 'H';


-- global types
-- ------------

-- global variables
-- ----------------

-- =========================================================================
--
-- FUNCTION:     isCommercialWeightValid
--
-- DESCRIPTION:  Compare Process and Commercial weights, return TRUE if Commercial Weight is valid
--
-- =========================================================================
FUNCTION isCommercialWeightValid (
	pi_ME_ID      IN  MAT.ME_ID%TYPE) RETURN BOOLEAN;


-- =========================================================================
--
-- FUNCTION:     isCommercialWeightValid
--
-- DESCRIPTION:  Compare Process and Commercial weights, return TRUE if Commercial Weight is valid
--
-- =========================================================================
FUNCTION isCommercialWeightValid (
	pi_MatPrjRec      IN  gloDefPrj.TypMatprjRec) RETURN BOOLEAN;

-- =========================================================================
--
-- PROCEDURE:     existsByName
--
-- DESCRIPTION:   Returns TRUE if row exists in MAT
--
-- =========================================================================
FUNCTION existsByName (
   pi_Bezeichnung      IN   Mat.BEZEICHNUNG%TYPE
  ) RETURN BOOLEAN;

-- =========================================================================
--
-- PROCEDURE:     setLabelPrintedDate
--
-- DESCRIPTION:   Set MAT.XDTLABELPRINTED to the current date
--
-- =========================================================================
PROCEDURE setLabelPrintedDate (
	pio_MatPrjRec      IN OUT  gloDefPrj.TypMatprjRec,
	pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- =========================================================================
--
-- PROCEDURE:     setAPA
--
-- DESCRIPTION:   Business Logic for action id SETAPA - to add APA
--
-- HISTORY:       MAH  2023-06-06 Created
--
-- =========================================================================
PROCEDURE setAPA (
	pio_MatPrjRec      IN OUT  gloDefPrj.TypMatprjRec,
	pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj,
	pi_AllowWaitingQD  IN      BOOLEAN := TRUE,
  pi_APADate         IN      DATE := sysdate
);
-- =========================================================================
--
-- PROCEDURE:     RemoveAPA
--
-- DESCRIPTION:   Business Logic for action id SETAPA - to remove APA
--
-- HISTORY:       MAH  2023-06-09 Created
--
-- =========================================================================
PROCEDURE RemoveAPA (
  pio_MatPrjRec      IN OUT  gloDefPrj.TypMatprjRec,
	pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- =========================================================================
--
-- PROCEDURE:     validateSetApa
--
-- DESCRIPTION:   Business Logic  for action id SETAPA - to Validate adding APA
--
-- =========================================================================
PROCEDURE validateSetApa (
	pi_MatPrjRec       IN OUT  gloDefPrj.TypMatprjRec,
	pi_AllowWaitingQD  IN      BOOLEAN := TRUE
);

-- =========================================================================
--
-- PROCEDURE:     validateRemoveApa
--
-- DESCRIPTION:   Business Logic  for action id SETAPA - to Validate removing APA
--
-- HISTORY:       MAH  2023-06-06 Created
--
-- =========================================================================
PROCEDURE validateRemoveApa (
	pi_MatPrjRec      IN OUT  gloDefPrj.TypMatprjRec
);

-- =========================================================================
--
-- PROCEDURE:     sendSPRMsg
--
-- DESCRIPTION:   Business Logic to send SPR triggered by APA flag
--
-- HISTORY:       zan  2023-06-06 Created
--
-- =========================================================================
PROCEDURE sendSPRMsg (
	pi_MeId      IN  MAT.ME_ID%TYPE
);


-- =========================================================================
--
-- FUNCTION:     isFirstOfSequence
--
-- DESCRIPTION:   Returns TRUE if material is first of his sequence
--								If no step id is sent, the one from material record is used.
-- HISTORY:       calvarez  2024-04-10 Created
--
-- =========================================================================
FUNCTION isFirstOfSequence (
	pi_MatPrjRec      IN  gloDefPrj.TypMatprjRec,
	pi_AG_ID					IN 	FAG.AG_ID%TYPE := NULL
)RETURN BOOLEAN;

-- =========================================================================
--
-- FUNCTION:     isLastOfSequence
--
-- DESCRIPTION:   Returns TRUE if material is last of his sequence
--								If no step id is sent, the one from material record is used.
-- HISTORY:       calvarez  2024-04-10 Created
--
-- =========================================================================
FUNCTION isLastOfSequence (
	pi_MatPrjRec      IN  gloDefPrj.TypMatprjRec,
	pi_AG_ID					IN 	FAG.AG_ID%TYPE := NULL
)RETURN BOOLEAN;

-- =========================================================================
--
-- FUNCTION:     getHeatGrade
--
-- DESCRIPTION:   Returns grade from heat related to material
--
-- HISTORY:       calvarez  2024-04-10 Created
--
-- =========================================================================
FUNCTION getHeatGrade (
	pi_MatPrjRec      IN  gloDefPrj.TypMatprjRec
)RETURN XHEAT.HEATGRADE%TYPE;

-- =========================================================================
--
-- FUNCTION:    checkMatQuantity
--
-- DESCRIPTION:  validates the quantity of the material provided in msg
--               LocationChangeRcv
--
-- HISTORY:      apatra 2023-10-24 created this function
--
--
-- @throws       gloErr4ERP
--
-- =========================================================================
FUNCTION checkMatQuantity(
  pi_ME_ID                      IN     MAT.ME_ID%TYPE
 ,pi_Quantity                   IN     MAT.GEW%TYPE
)
RETURN  BOOLEAN;

-- ===========================================================================
--
-- FUNCTION:    getProductionStatus
--
-- DESCRIPTION: Returns a production status code:
--     - X (scrap):					MAT is booked out with Quality disposition 3A
--     - A (Accepted):			Accepted 1A = has PO, has no blocking defects and coil disposition is 1A
--                          Accepted 2A = has no blocking defects and coil disposition is 2A (can
--                          be allocated or not)
--		 - P (Pending):				MAT has blocking defects unsettled.
--     - J (Out of Order):  Does not have PO and is 1A
--                          OR does not have PO and has blocking defects.
--
-- HISTORY:     aperez 2024-07-02 created
--
-- @param		pi_mat		MAT to be checked
-- @return	Production status as described above.
--
-- @throws none
--
-- ===========================================================================
FUNCTION getProductionStatus (
	pi_me_id		IN	MAT.ME_ID%TYPE)
RETURN VARCHAR2;


-- ===========================================================================
--
-- FUNCTION:    getProductionStatus
--
-- DESCRIPTION: Returns a production status code:
--     - X (scrap):					MAT is booked out with Quality disposition 3A
--     - A (Accepted):			Accepted 1A = has PO, has no blocking defects and coil disposition is 1A
--                          Accepted 2A = has no blocking defects and coil disposition is 2A (can
--                          be allocated or not)
--		 - P (Pending):				MAT has blocking defects unsettled.
--     - J (Out of Order):  Does not have PO and is 1A
--                          OR does not have PO and has blocking defects.
--
-- HISTORY:     aperez 2024-07-02 created
--
-- @param		pi_mat		MAT to be checked
-- @return	Production status as described above.
--
-- @throws none
--
-- ===========================================================================
FUNCTION getProductionStatus (
	pi_mat		IN	MAT%ROWTYPE)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getHeatShift
--
-- DESCRIPTION: Returns shif id in which heat arrived to secondary treatment
--
-- HISTORY:     calvarez 2024-08-19 created
--
-- @param		pi_mat		MAT to be checked
-- @return         		Shif id.
--
-- @throws none
--
-- ===========================================================================
FUNCTION getHeatShift (
	pi_me_id		IN	MAT.ME_ID%TYPE)
RETURN PRODUCTIONJOURNAL.SHIFTID%TYPE;
-- ===========================================================================
--
-- FUNCTION:    getInvoicedStatus
--
-- DESCRIPTION: Returns 'Y' if coil invoiced date exists
--
-- HISTORY:     calvarez 2024-09-23 created
--
--
-- @throws none
--
-- ===========================================================================
FUNCTION getInvoicedStatus (
	pi_me_id		IN	MAT.ME_ID%TYPE)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getProductionDate
--
-- DESCRIPTION: Gets the production date of a MAT:
--   - If it is a heat, it is the MATCHAR HEAT_END_EAF.
--   - If it is a slab, it is the MATCHAR DATI_SLAB_CUT.
--   - if it is an HR coil, it corresponds to the Rolling day.
--   - If it is a pickled coil, it corresponds to the pickling date.
--
-- HISTORY:     aperez 2024-09-26 created
--
-- @param pi_me_id	MAT to check.
-- @return          Production Date. NULL if not a coil, material type not found,
-- 									or rolling/pickling event not found.
--
-- ===========================================================================
FUNCTION getProductionDate (
	pi_mat	IN	MAT%ROWTYPE)
RETURN DATE;

-- ===========================================================================
--
-- FUNCTION:    getProductionDate
--
-- DESCRIPTION: Gets the production date of a MAT:
--   - If it is a heat, it is the MATCHAR HEAT_END_EAF.
--   - If it is a slab, it is the MATCHAR DATI_SLAB_CUT.
--   - if it is an HR coil, it corresponds to the Rolling day.
--   - If it is a pickled coil, it corresponds to the pickling date.
--
-- HISTORY:     aperez 2024-09-26 created
--
-- @param pi_me_id	MAT to check.
-- @return          Production Date. NULL if not a coil, material type not found,
-- 									or rolling/pickling event not found.
--
-- ===========================================================================
FUNCTION getProductionDate (
	pi_me_id	IN	MAT.ME_ID%TYPE)
RETURN DATE;

-- ===========================================================================
--
-- FUNCTION:    getLabelDate
--
-- DESCRIPTION: Gets the date to be printed on a coil's label
--
-- HISTORY:     mzietara 2024-10-30 created
--
-- @param       pi_mat - MAT to check.
-- @return
--
-- ===========================================================================
FUNCTION getLabelDate (
  pi_mat	IN	MAT%ROWTYPE
) RETURN DATE;

-- ===========================================================================
--
-- FUNCTION:    getLabelDate
--
-- DESCRIPTION: Gets the date to be printed on a coil's label
--
-- HISTORY:     mzietara 2024-10-30 created
--
-- @param 			pi_me_id	ME_ID of the coil
-- @return
--
-- ===========================================================================
FUNCTION getLabelDate (
  pi_me_id	IN	MAT.ME_ID%TYPE
) RETURN DATE;

-- ===========================================================================
--
-- FUNCTION:    isHireworkCoil
--
-- DESCRIPTION: This function checks if this is a hirework coil and returns
-- a Y/N char. Hireworks coils are coils that do not belong to Sestao
-- plant but rather to another AM plant (Asturias for instance) and are sent
-- to Sestao for pickling. Currently, they are identified because the second
-- character or their LOCAL name is a Z.
-- This applies only for coils.
--
-- HISTORY:     aperez 2024-09-26 created
--
-- @param pi_mat   MAT container to check
-- @return         Y if this is a hirework coil. N in any other case.
--
-- ===========================================================================
FUNCTION isHireworkCoil(
	pi_mat	IN	MAT%ROWTYPE
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    isHireworkCoil
--
-- DESCRIPTION: This function checks if this is a hirework coil and returns
-- a Y/N char. Hireworks coils are coils that do not belong to Sestao
-- plant but rather to another AM plant (Asturias for instance) and are sent
-- to Sestao for pickling. Currently, they are identified because the second
-- character or their LOCAL name is a Z.
-- This applies only for coils.
--
-- HISTORY:     aperez 2024-09-26 created
--
-- @param pi_me_id Internal ID of the MAT to be checked.
-- @return         Y if this is a hirework coil. N in any other case.
--
-- ===========================================================================
FUNCTION isHireworkCoil (
	pi_me_id	IN	MAT.ME_ID%TYPE)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getQuality
--
-- DESCRIPTION: Gets quality related to given CLASE CALIDAD.
--
-- HISTORY:     calvarez 2024-10-02 created
--
--
-- ===========================================================================
FUNCTION getQuality (
	pi_ME_ID	IN	MAT.ME_ID%TYPE)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getQualityName
--
-- DESCRIPTION: Gets quality related to given CLASE CALIDAD.
--
-- HISTORY:     calvarez 2024-10-02 created
--
--
-- ===========================================================================
FUNCTION getQualityName (
	pi_ME_ID	IN	MAT.ME_ID%TYPE)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getShipmentDate
--
-- DESCRIPTION: Gets the shipment date of a MAT. Currently it just returns the
-- field MAT.DTBOOKEDOUT, but this method was created because at one point of the
-- project the Shipment date was more complicated to get than that.
--
-- HISTORY:     aperez 2024-10-03 created
--
-- @param pi_mat   MAT container to check
-- @return         Shipment date if coil shipped, else null.
--
-- ===========================================================================
FUNCTION getShipmentDate(
	pi_mat MAT%ROWTYPE
)
RETURN DATE;

-- ===========================================================================
--
-- FUNCTION:    getShipmentDate
--
-- DESCRIPTION: Gets the shipment date of a MAT. Currently it just returns the
-- field MAT.DTBOOKEDOUT, but this method was created because at one point of the
-- project the Shipment date was more complicated to get than that.
--
-- HISTORY:     aperez 2024-10-03 created
--
-- @param pi_me_id Internal ID of the MAT to be checked.
-- @return         Shipment date if coil shipped, else null.
--
-- ===========================================================================
FUNCTION getShipmentDate(
	pi_ME_ID	IN	MAT.ME_ID%TYPE
)
RETURN DATE;


-- ===========================================================================
--
-- FUNCTION:    getLastProdStepTyp
--
-- DESCRIPTION: Gets last production step type
--
-- HISTORY:     calvarez 2024-10-07 created
--
--
-- ===========================================================================
FUNCTION getLastProdStepTyp(
	pi_ME_ID	IN	MAT.ME_ID%TYPE
)
RETURN ANLAGE.ANLAGENART%TYPE;

 -- ===========================================================================
--
-- FUNCTION:    getTundishSeqId
--
-- DESCRIPTION: Returns the Tundish sequence ID of a MAT.
--   - For Heats, we read it directly from the table XHEAT
--   - For Slabs, we join MAT to PGZ to XHEAT
--   - For HR Coils, we join MAT to PGZA to XHEAT.
--   - For pickled coils, we recover the HR coil from column MAT.XHRCOIL and then
--     we join to PGZA and to XHEAT.
--
-- HISTORY:     aperez 2024-10-31 created
--
-- @param pi_me_id Internal ID of the MAT to be checked.
-- @return         Tundish sequence ID for the MAT
--
-- ===========================================================================
FUNCTION getTundishSeqId (
	pi_me_id		IN	MAT.ME_ID%TYPE)
RETURN XHEAT.TUNDISHSEQID%TYPE;

-- ===========================================================================
--
-- FUNCTION:    isDeallocated
--
-- DESCRIPTION: Returns 'Y' if the material is deallocated, else 'N'.
--							Rework order does not count as allocated.
--
-- HISTORY:     calvarez 2024-11-22 created
--
--
-- ===========================================================================
FUNCTION isDeallocated(
	pi_ME_ID	IN	MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    isCoilToBeCutOnPicklingLine
--
-- DESCRIPTION: Checking if cutting flag (IsPickedAsDouble) has been provided
--              for ESM message and stored in MATCHAR table (on related slab)
--
-- HISTORY:     mzietara 2024-11-26 created
--
-- @pi_Mat      mat record of coil to be checked
-- @return      TRUE  - IsPickedAsDouble is sent with value 'Y'
--              FALSE - otherwise
--
-- ===========================================================================
FUNCTION isCoilToBeCutOnPicklingLine (
  pi_Mat         IN      MAT%ROWTYPE)
RETURN BOOLEAN;

-- ===========================================================================
--
-- FUNCTION:    getCoilExternalDiameter
--
-- DESCRIPTION: Calculation of external diameter based on weight, width,
--              inner diameter and density
--
-- HISTORY:     mzietara 2024-12-10 created
--
-- @pi_Mat      mat record of coil to calculate the external diameter
-- @return
--
-- ===========================================================================
FUNCTION getCoilExternalDiameter (
  pi_Mat         IN       MAT%ROWTYPE,
  pi_Density     IN       NUMBER := gloParameterPrj.GETDENSITYDEFAULT)
RETURN MAT.DIAGONALE%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getCoilExternalDiameter
--
-- DESCRIPTION: Calculation of external diameter - overloaded function
--
-- HISTORY:     mzietara 2024-12-10 created
--
-- @pi_Mat      mat geo data
-- @return
--
-- ===========================================================================
FUNCTION getCoilExternalDiameter (
  pi_MatGeoData  IN       gloDefPES.typMatGeometrie,
  pi_Density     IN       NUMBER := gloParameterPrj.GETDENSITYDEFAULT)
RETURN MAT.DIAGONALE%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getCoilLength
--
-- DESCRIPTION: Calculation of length based on weight, width and thickness
--
-- HISTORY:     mzietara 2024-12-10 created
--
-- @pi_Mat      mat record of coil to calculate the length
-- @return
--
-- ===========================================================================
FUNCTION getCoilLength (
  pi_Mat         IN       MAT%ROWTYPE,
  pi_Density     IN       NUMBER := gloParameterPrj.GETDENSITYDEFAULT)
RETURN MAT.LAENGE%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getCoilLength
--
-- DESCRIPTION: Calculation of length based on weight, width and thickness
--
-- HISTORY:     mzietara 2024-12-10 created
--
-- @pi_Mat      mat geo data
-- @return
--
-- ===========================================================================
FUNCTION getCoilLength (
  pi_MatGeoData  IN       gloDefPES.typMatGeometrie,
  pi_Density     IN       NUMBER := gloParameterPrj.GETDENSITYDEFAULT)
RETURN MAT.DIAGONALE%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getMatAtReferenceDate
--
-- DESCRIPTION: Gets MAT info from MAT or MATHIST table depending on the date
-- provided as input parameter. In any case, we return a MAT%ROWTYPE variable.
--
-- HISTORY:     aperez 2024-12-23 created
--
-- @pi_me_id    MAT ID
-- @pi_ref_date Reference date
-- @return      MAT info
--
-- ===========================================================================
FUNCTION getMatAtReferenceDate(
  pi_me_id    IN  MAT.ME_ID%TYPE,
  pi_ref_date IN  DATE
)
RETURN MAT%ROWTYPE;

-- ===========================================================================
--
-- FUNCTION:    getOutputWeightProduction
--
-- DESCRIPTION: Gets MAT weight and the 'REWORK_WEIGHT' from POSTEPCHAR table
-- and calculate the expected output weight to show in the Production screens
-- for Production Pickling group lines and wharehouse line (scrapWeight in this case)
--
-- HISTORY:     sbarreras 2024-12-24 created
--
-- @pi_me_id    MAT ID
-- @pi_fa_nr    FA_NR
-- @pi_postep   AG_ID
-- @pi_line     possible values: 'PKL' for pickling group and 'WHS' for wharehouse
-- @return      calculated output weight
--
-- ===========================================================================
FUNCTION getOutputWeightProduction(
  pi_me_id    IN  MAT.ME_ID%TYPE,
  pi_fa_nr    IN  FAG.FA_NR%TYPE,
	pi_postep   IN  FAG.AG_ID%TYPE,
	pi_line     IN  VARCHAR2
)
RETURN NUMBER;

-- ===========================================================================
--
-- FUNCTION:    getOutputWidthProduction
--
-- DESCRIPTION: Gets MAT width and the 'REWORK_TRIM' from POSTEPCHAR table
-- and calculate the expected output width to show in the Production screens
-- for Production Pickling group lines
--
-- HISTORY:     sbarreras 2025-01-13 created
--
-- @pi_me_id    MAT ID
-- @pi_fa_nr    FA_NR
-- @pi_postep   AG_ID
-- @return      calculated output width
--
-- ===========================================================================
FUNCTION getOutputWidthProduction(
  pi_me_id    IN  MAT.ME_ID%TYPE,
  pi_fa_nr    IN  FAG.FA_NR%TYPE,
	pi_postep   IN  FAG.AG_ID%TYPE
)
RETURN NUMBER;

-- ===========================================================================
--
-- FUNCTION:    isQualityFlagMarked
--
-- DESCRIPTION: checks if one of the quality flags (AutoControl or QualityTech) is marked as checked
--
-- HISTORY:     mzietara 2025-01-13 created
--
-- @param pi_ME_ID - material ID
-- @return         ...
--
-- @throws none
--
-- ===========================================================================
FUNCTION isQualityFlagMarked (
  pi_ME_ID                  IN      MAT.ME_ID%TYPE
)
RETURN BOOLEAN;

-- ===========================================================================
--
-- FUNCTION:    isCutCoil
--
-- DESCRIPTION: Checks if a coil is the child of a bigger coil, this is, if it
-- was created as a result of cutting a mother coil.
-- For this purpose, we check the genealogy of the coil, and try to find another
-- coil that has a different name but the same ERP Material NR.
--
-- HISTORY:     aperez 2025-01-08 created
--              aperez 2025-01-10 Moved to entMatPrx
--
-- @param pi_me_id  ME_ID of the coil to be checked.
-- @return          Y or N
--
-- ===========================================================================
FUNCTION isCutCoil (
  pi_me_id    IN  MAT.ME_ID%TYPE)
RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getParentOfCutCoil
--
-- DESCRIPTION: For a given cut coil, searches the parent coil, this is, the closest
-- coil in the genealogy that has a different name but the same ERP Material NR.
--
-- HISTORY:     aperez 2025-01-14 created
--
-- @param 	pi_me_id  ME_ID of the coil to be checked.
-- @return 	Parent coil found.
--
-- ===========================================================================
FUNCTION getParentOfCutCoil(
  pi_me_id    IN  MAT.ME_ID%TYPE)
RETURN MAT%ROWTYPE;

-- ===========================================================================
--
-- FUNCTION:    getChildrenOfCoil
--
-- DESCRIPTION: For a given coil, searches the children coils, these are, the closest
-- coils in the genealogy that have a different name
--
-- HISTORY:     mzietara 2025-04-08 created
--
-- @param   pi_me_id  ME_ID of the coil to be checked.
-- @return  Children coils found.
--
-- ===========================================================================
FUNCTION getChildrenOfCoil(
  pi_me_id    IN  MAT.ME_ID%TYPE)
RETURN gloDefPrj.TypMatprjRec_L;

-- ===========================================================================
--
-- FUNCTION:    getOilingCode
--
-- DESCRIPTION: Returns oiling code
--
-- HISTORY:     calvarez 2025-01-30 created
--
-- @param 	pi_me_id  ME_ID of the coil to be checked.
--
-- ===========================================================================
FUNCTION getOilingCode(
  pi_me_id    IN  MAT.ME_ID%TYPE)
RETURN PGROCHAR.CVALUE%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getCoilXCarb
--
-- DESCRIPTION: Returns oiling code
--
-- HISTORY:     calvarez 2025-01-30 created
--
-- @param 	pi_me_id  ME_ID of the coil to be checked.
--
-- ===========================================================================
FUNCTION getCoilXCarb(
  pi_me_id    IN  MAT.ME_ID%TYPE)
RETURN XVLXCARB.XCARBTYP%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getProgramPickledNo
--
-- DESCRIPTION: Returns programmed pickled number
--
-- HISTORY:     calvarez 2025-01-30 created
--
-- @param 	pi_me_id  ME_ID of the coil to be checked.
--
-- ===========================================================================
FUNCTION getProgramPickledNo(
  pi_me_id    IN  MAT.ME_ID%TYPE)
RETURN NUMBER;

-- ===========================================================================
--
-- FUNCTION:    isQualityFlagMarkedCHAR
--
-- DESCRIPTION: checks if one of the quality flags (AutoControl or QualityTech) is marked as checked
--
-- HISTORY:     ms 2025-04-17 created
--
-- @param pi_ME_ID - material ID
-- @return         ...
--
-- @throws none
--
-- ===========================================================================
FUNCTION isQualityFlagMarkedCHAR (
  pi_ME_ID                  IN      MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

END entMatPrx;--