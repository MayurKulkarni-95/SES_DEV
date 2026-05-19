CREATE OR REPLACE PACKAGE kmpSampPrj AS
-- ===========================================================================
-- Copyright (C) 2008 PSI BT
--
-- PACKAGE:      kmpSampPrj
--
-- DESCRIPTION:  project specifc functions of the sampling administration
--
-- USAGE EXAMPLE:
--
-- HISTORY:      spo  27.06.08 created
--               spo  25.05.11 Use REFTYPE, REFKEY instead of ME_ID
--               spo  07.05.12 support flexible material reference in sample planning
--               spo  01.05.13  Sample planning based on TESTREQUIREMENT
--
-- (PRJ) last update $Author: lnevrala $ $Date:: 2023-08-30 21:22:44 +0530 #$ $Revision: 780 $
-- (STD) last update #Author: ASprock # #Date:: 2020-06-23 09:40:06 +0200 ## #Revision: 172797 #
--
-- ===========================================================================
--
-- Global constants
-- ----------------
--

--
-- Global types
-- ------------
--
-- Global variables
-- ----------------

--
-- ===========================================================================
--
-- PROCEDURE:    SetSampleID
--
-- DESCRIPTION:  create sample ID from information contained in SampMat and
--               set it in SampMat.
--
--               This procedure does no update.
--               It only modifies the variable pio_SampMat!
--
-- HISTORY:      spo  27.06.08 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE SetSampleID(
  pio_Samp_Mat         IN OUT SAMP_MAT%ROWTYPE
);

-- ===========================================================================
--
-- PROCEDURE:    SetHeatID
--
-- DESCRIPTION:  lookup heatID for SampMat.ME_ID and set it in SampMat.
--
--               This procedure does no update.
--               It only modifies the variable pio_SampMat!
--
-- HISTORY:      spo  30.06.08 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE SetHeatID(
  pio_Samp_Mat         IN OUT SAMP_MAT%ROWTYPE
);

-- ===========================================================================
--
-- PROCEDURE:    SetTestArea
--
-- DESCRIPTION:  lookup Test Area for SampMat.ANLAGE and set it in SampMat.
--
--               This procedure does no update.
--               It only modifies the variable pio_SampMat!
--
-- HISTORY:      spo  30.06.08 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE SetTestArea(
  pio_Samp_Mat         IN OUT SAMP_MAT%ROWTYPE
);

-- ===========================================================================
--
-- PROCEDURE:    setRefLocalID
--
-- DESCRIPTION:  lookup local ident for SampMat.REFTYPE, REFKEY and set it
--               in SampMat.REFLOCALID
--
--               This procedure does no update.
--               It only modifies the variable pio_SampMat!
--
-- HISTORY:      spo  25.05.11 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE setRefLocalID(
  pio_Samp_Mat         IN OUT SAMP_MAT%ROWTYPE
);

-- ===========================================================================
--
-- PROCEDURE:    completeMatRef
--
-- DESCRIPTION:  if only Refkey is set, add matching reftype and
--               reflocalid
--
--               This procedure does no update.
--               It only modifies the variable pio_SampMat!
--
-- HISTORY:      spo  08.11.12 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE completeMatRef(
  pio_Samp_Mat         IN OUT SAMP_MAT%ROWTYPE
);

-- ===========================================================================
--
-- PROCEDURE:   RequestAllResults
--
-- DESCRIPTION: Lookup characteristics for all tests of sample and send request to Lab.
--              Invoked from kmpSampPes.requestResults, which the standard
--              calls on sampleTaken.
--              Since 5.09
--
-- @param  pi_Samp_Mat     samp_mat record of sample
-- @param  po_Transmitted  TRUE->samp state changes to TRALA
--
-- HISTORY:     bzv  17.12.14 telegram generation is triggered
--
-- EXCEPTION:   none
--
-- ===========================================================================
PROCEDURE RequestAllResults(
  pi_Samp_Mat         IN      SAMP_MAT%ROWTYPE,
  po_Transmitted          OUT BOOLEAN
);

-- ===========================================================================
--
-- PROCEDURE:   RequestResults
--
-- DESCRIPTION: Since 5.09 only kept for backward compatibility.
--              kmpSampPes.requestResults invokes this in a loop for
--              each test of a sample.
--              Hint: RequestAllResults is afterwards invoked once per sample.
--
-- HISTORY:     spo  27.06.08 created
--              spo  09.08.11 changed logic: request results according to
--                            test instructions
--              spo  04.03.13 added parameter po_Transmitted
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE RequestResults(
  pi_Samp_Mat         IN      SAMP_MAT%ROWTYPE,
  pi_TInstrID         IN      TESTINSTRUCTION.TestInstructionID%TYPE,
  po_Transmitted          OUT BOOLEAN
);

-- ===========================================================================
--
-- PROCEDURE:   PrintSampleLabel
--
-- DESCRIPTION: Initiate printing of sample label
--
-- HISTORY:     spo  03.07.08 created
--              spo  24.01.13 added pi_NumOfLables
--              spo  24.04.13 added more parameters
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE PrintSampleLabel(
  pi_Samp_Mat         IN  SAMP_MAT%ROWTYPE,
  pi_NumOfLables      IN  INTEGER := 1,
  pi_LngCode          IN  VARCHAR2 := NULL,
  pi_Report           IN  VARCHAR2 := NULL,
  pi_Printer          IN  VARCHAR  := NULL,
  pi_Preview          IN  VARCHAR2 := NULL, -- Y/N
  po_Bewnr            OUT NUMBER
);

-- ===========================================================================
--
-- PROCEDURE:   PrintLabel4ExtSamp
--
-- DESCRIPTION: Initiate printing of sample label for external sample
--
-- HISTORY:     spo  04.09.14 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE PrintLabel4ExtSamp(
  pi_Samp_Mat         IN  SAMP_MAT%ROWTYPE,
  pi_Mat4ExtSample    IN  MAT4EXTSAMPLE%ROWTYPE,
  pi_NumOfLables      IN  INTEGER := 1,
  pi_LngCode          IN  VARCHAR2 := NULL,
  pi_Report           IN  VARCHAR2 := NULL,
  pi_Printer          IN  VARCHAR  := NULL,
  pi_Preview          IN  VARCHAR2 := NULL, -- Y/N
  po_Bewnr            OUT NUMBER
);

-- ===========================================================================
--
-- PROCEDURE:   CheckResults4SampLock
--
-- DESCRIPTION: user Exit for function 'Lock sample until result available'.
--              Checks whether the given sample has SampLock='Y'
--              and results have not yet been received.
--              If this is the case, po_Success returns FALSE and
--              the corresponding SAMP_MAT record is returned in po_SampMat
--              for usage in messages.
--              If this is not the case, po_Success returns TRUE
--              and po_SAMPMAT returns NULL.
--
--
-- HISTORY:     mw   24.02.09 created
--              spo  31.08.11 logic changed: handle only specific sample
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE CheckResults4SampLock(
  pi_SampMatID      IN      SAMP_MAT.SampMatID%TYPE,
  po_Success           OUT  BOOLEAN,
  po_SampMat           OUT  SAMP_MAT%ROWTYPE);

-- ===========================================================================
--
-- PROCEDURE:   getOptions4SampLock
--
-- DESCRIPTION: user Exit for function 'Lock sample until result available'.
--              Returns values for defect creation
--              (defect type, defect origin etc)
--              Replaces use of entry 'SAMPLOCK' in tables SIVCONFIG_HEAD, SIVCONFIG
--
-- HISTORY:     spo  18.11.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE getOptions4SampLock(
  pio_SampMat       IN OUT  SAMP_MAT%ROWTYPE,
  po_DefectType        OUT  MATFEHLER.FEHLERTYP%TYPE,
  po_DefectOrigin      OUT  MATFEHLER.FEHLERVERURSACHER%TYPE,
  po_Responsible       OUT  MATFEHLER.FEHLERMANDANT%TYPE,
  po_Severity          OUT  MATFEHLER.AUSPRAEGUNG%TYPE,
  po_BlockMode         OUT  MATFEHLER.BLOCKMODE%TYPE,
  po_BlockSteptype     OUT  MATFEHLER.BLOCKAGTYP%TYPE,
  pio_EK            IN OUT  gloDefprj.typEreigniskontextprj,
  pio_EAttr_L       IN OUT  gloDef.typEreignisAttr_L
  );

-- ===========================================================================
-- FUNCTION:    needsSampLock
--
-- DESCRIPTION: Check if a sample has the SAMPLOCK flag set and
--              has missing results
--
--              pio_SampMat       = Sample record
--              pio_EK            = event context from caller
--              pio_EAttr_L       = event attributes
--
-- HISTORY:      spo   18.11.13  creation
--
-- ===========================================================================
FUNCTION  needsSampLock(
  pio_SampMat        IN OUT  SAMP_MAT%ROWTYPE,
  pio_EK             IN OUT  gloDefprj.typEreigniskontextprj,
  pio_EAttr_L        IN OUT  gloDef.typEreignisAttr_L
  ) RETURN BOOLEAN;

-- ===========================================================================
-- PROCEDURE:   performSampLock
--
-- DESCRIPTION: lock material(s) related to sample that has the SAMPLOCK
--              flag set and has missing results
--
--              pio_SampMat       = Sample record
--              pio_EK            = event context from caller
--              pio_EAttr_L       = event attributes
--
-- HISTORY:      spo   18.11.13  creation
--
-- ===========================================================================
PROCEDURE  performSampLock(
  pio_SampMat        IN OUT  SAMP_MAT%ROWTYPE,
  pio_EK             IN OUT  gloDefprj.typEreigniskontextprj,
  pio_EAttr_L        IN OUT  gloDef.typEreignisAttr_L
  );

-- ===========================================================================
-- PROCEDURE:   releaseSampLock
--
-- DESCRIPTION: unlock material(s) related to sample that has the SAMPLOCK
--              flag set and has no more missing results
--
--              pio_SampMat       = Sample record
--              pio_EK            = event context from caller
--              pio_EAttr_L       = event attributes
--
-- HISTORY:      spo   18.11.13  creation
--
-- ===========================================================================
PROCEDURE  releaseSampLock(
  pio_SampMat        IN OUT  SAMP_MAT%ROWTYPE,
  pio_EK             IN OUT  gloDefprj.typEreigniskontextprj,
  pio_EAttr_L        IN OUT  gloDef.typEreignisAttr_L
  );

-- ===========================================================================
--
-- PROCEDURE:    checkSampMat4Inheritance
--
-- DESCRIPTION:  Checks for a given sample and a new material with ME_Id_Child
--               whether the sample should be inherited from mother to child.
--
-- RETURN:       TRUE if to inherit,
--               FALSE if not to inherit,
--
-- HISTORY:      hau  12.07.10 created
--
-- ===========================================================================
FUNCTION checkSampMat4Inheritance(
  pi_Samp_Mat        IN  Samp_Mat%ROWTYPE,
  pi_ME_IdChild      IN  Mat.ME_Id%TYPE,
  pi_P_StatusMother  IN  Mat.P_Status%TYPE
)  RETURN BOOLEAN;


-- ===========================================================================
--
-- PROCEDURE:   preInheritSamples
--
-- DESCRIPTION: project specific actions before inherit samples
--
-- HISTORY:     spo  26.06.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE preInheritSamples(
  pi_ME_IDMother       IN     MAT.ME_ID%TYPE,
  pi_ME_IDChild        IN     MAT.ME_ID%TYPE,
  pi_MatBezChild       IN     MAT.Bezeichnung%TYPE,
  pi_MotherConsumed    IN     BOOLEAN,
  pi_SampleToBeCopied  IN     BOOLEAN,
  pi_SampleToBeMoved   IN     BOOLEAN,
  pio_SampMatRec       IN OUT SAMP_MAT%ROWTYPE
  );

-- ===========================================================================
--
-- PROCEDURE:   postInheritSamples
--
-- DESCRIPTION: project specific actions after inherit samples
--
-- HISTORY:     spo  26.06.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE postInheritSamples(
  pi_ME_IDMother     IN     MAT.ME_ID%TYPE,
  pi_ME_IDChild      IN     MAT.ME_ID%TYPE,
  pi_MatBezChild     IN     MAT.Bezeichnung%TYPE,
  pi_MotherConsumed  IN     BOOLEAN,
  pi_SampleCopied    IN     BOOLEAN,
  pi_SampleMoved     IN     BOOLEAN,
  pi_SampMatIDOld    IN     SAMP_MAT.SampMatID%TYPE,
  pi_SampMatIDNew    IN     SAMP_MAT.SampMatID%TYPE
  );

-- ===========================================================================
--
-- PROCEDURE:   removeSample4Planscope
--
-- DESCRIPTION: remove samples planned with this plan scope
--
-- HISTORY:     spo  10.08.11 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE removeSample4Planscope(
  pi_PlanScope         IN       SAMP_MAT.PlanScope%TYPE
);

-- ===========================================================================
--
-- PROCEDURE:    CancelSampleTaken
--
-- DESCRIPTION:  For cancelling of sample taken event
--
-- HISTORY:      spo  23.08.11 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE CancelSampleTaken(
  pi_SampMatID     IN       Samp_Mat.SampMatID%TYPE
  );

-- ===========================================================================
--
-- PROCEDURE:   postResultValidation
--
-- DESCRIPTION: prj specific actions after validation/invalidation) of sample
--              result (change of SAMP_RESULT.VALID)
--
-- HISTORY:     spo  22.02.12 created
--              spo  09.01.17 renamed in release 5.14 (was: postResultApproval)
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE postResultValidation(
  pi_SampMatID        IN         SAMP_RESULT.SampMatID%TYPE,
  pi_Serno            IN         SAMP_RESULT.Serno%TYPE,
  pi_Valid            IN         SAMP_RESULT.Valid%TYPE
  );

-- ===========================================================================
--
-- PROCEDURE:   postSampleTaken
--
-- DESCRIPTION: prj specific actions after taking a sample
--
-- HISTORY:     mpi  20.06.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE postSampleTaken(
  pi_SampMat       IN       SAMP_MAT%ROWTYPE,
  pi_Samp_Ident    IN       Samp_Mat.Samp_Ident%TYPE,
  pi_dtTaken       IN       Samp_Mat.dtTaken%TYPE DEFAULT SYSDATE,
  pio_EK           IN OUT   gloDefPrj.typEreigniskontextPrj
);


-- ===========================================================================
--
-- PROCEDURE:   postSampleNotTaken
--
-- DESCRIPTION: prj specific actions after not taking a sample
--
-- HISTORY:     mpi  20.06.13 created
--              spo  12.07.17 added parameter pi_ReplSampMatID
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE postSampleNotTaken(
  pi_SampMatID          IN         SAMP_MAT.SAMPMATID%TYPE,
  pi_ReasonCode         IN         SAMP_MAT.REASONCODE%TYPE,
  pi_Comment            IN         SAMP_MAT.MESComment%TYPE DEFAULT NULL,
  pi_ReplSampMatID      IN         SAMP_MAT.SAMPMATID%TYPE DEFAULT NULL
);

-- ===========================================================================
--
-- PROCEDURE:   postInvalidateSample
--
-- DESCRIPTION: actions after invalidating sample
--
-- HISTORY:     mpi  24.06.13 created
--              spo  09.05.18 call interface changed (from release 5.17)
--                            was: pi_SampMatID, pi_SampleReplacement (Y/N)
--                            now, if a replace sample has been created its
--                            SampMatID is passed in as pi_ReplSampMatID.
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE postInvalidateSample(
  pi_SampMatId          IN    SAMP_MAT.SAMPMATID%TYPE,
  pi_ReplSampMatID      IN    SAMP_MAT.SAMPMATID%TYPE
);

-- ===========================================================================
--
-- PROCEDURE:   postReceiveInLab
--
-- DESCRIPTION: actions after receiving sample in lab
--              (sample was accepted)
--
-- HISTORY:     mpi  24.06.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE postReceiveInLab(
  pi_SampMatId            IN    SAMP_MAT.SAMPMATID%TYPE
);

-- ===========================================================================
--
-- PROCEDURE:   postRejectedInLab
--
-- DESCRIPTION: actions after receiving sample in lab
--              (sample was rejected)
--
-- HISTORY:     spo  09.05.18 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE postRejectedInLab(
  pi_SampMatId          IN    SAMP_MAT.SAMPMATID%TYPE,
  pi_ReplSampMatID      IN    SAMP_MAT.SAMPMATID%TYPE
);


-- ===========================================================================
--
-- PROCEDURE:   checkReason
--
-- DESCRIPTION: check if event to be booked requires a reason
--              if yes: check if reason was entered, else throw exception
--
-- HISTORY:     spo  01.07.13 created
--
-- EXCEPTION:   gloErr4PES.raiseReasonRequired
--
-- ===========================================================================
PROCEDURE checkReason(
  pi_ReasonCodeGroup  IN     VLQMACTIONCODE2SET.ACTIONCODEGROUP%TYPE,
  pi_ReasonCodeSet    IN     VLQMACTIONCODE2SET.ACTIONCODESET%TYPE,
  pi_ReasonCode       IN     VLQMACTIONCODE2SET.ACTIONCODE%TYPE
);

-- ===========================================================================
--
-- PROCEDURE:   handleMatDimension
--
-- DESCRIPTION: book changes to material dimensions by sample taking
--
-- HISTORY:     spo  03.07.13 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE handleMatDimension(
  pi_SampMat       IN       SAMP_MAT%ROWTYPE,
  pio_EK           IN OUT   gloDefPrj.typEreigniskontextPrj
);

-- ===========================================================================
--
-- PROCEDURE:    postChangeMaterial
--
-- DESCRIPTION:  prj checks and actions after changing material reference of sample
--
-- HISTORY:      spo  14.08.13 created
--               spo  30.07.14 added old and new QTAGs
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE postChangeMaterial(
  pio_SampMat           IN OUT     SAMP_MAT%ROWTYPE,
  pi_OldRefType         IN         SAMP_MAT.REFTYPE%TYPE,
  pi_OldRefKey          IN         SAMP_MAT.REFKEY%TYPE,
  pi_OldQTAG            IN         SAMP_MAT.QTAG%TYPE,
  pi_NewRefType         IN         SAMP_MAT.REFTYPE%TYPE,
  pi_NewRefKey          IN         SAMP_MAT.REFKEY%TYPE,
  pi_NewQTAG            IN         SAMP_MAT.QTAG%TYPE
  );

-- ===========================================================================
--
-- PROCEDURE:    getBeforeAfterPOStep
--
-- DESCRIPTION:  get previous and next PO step type for a material
--
-- HISTORY:      spo  11.11.14 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE getBeforeAfterPOStep(
  pi_RefType         IN         SAMP_MAT.REFTYPE%TYPE,
  pi_RefKey          IN         SAMP_MAT.REFKEY%TYPE,
  pi_QTAG            IN         SAMP_MAT.QTAG%TYPE,
  po_AGTYPBefore     OUT        SAMP_MAT.AGTYP%TYPE,
  po_AGTYPAfter      OUT        SAMP_MAT.AGTYP%TYPE,
  po_AnlageAfter     OUT        SAMP_MAT.ANLAGE%TYPE
  );

-- ===========================================================================
--
-- PROCEDURE:    getBeforeAfterQPOStep
--
-- DESCRIPTION:  get QPOStepID of previous and next PO step for a material
--
-- HISTORY:      spo  20.03.18 created
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE getBeforeAfterQPOStep(
  pi_RefType         IN         SAMP_MAT.REFTYPE%TYPE,
  pi_RefKey          IN         SAMP_MAT.REFKEY%TYPE,
  pi_QTAG            IN         SAMP_MAT.QTAG%TYPE,
  po_POIDBefore      OUT        SAMP_MAT.FA_NR%TYPE,
  po_AGTYPBefore     OUT        SAMP_MAT.AGTYP%TYPE,
  po_QPOStepIDBefore OUT        SAMP_MAT.QPOStepID%TYPE,
  po_POIDAfter       OUT        SAMP_MAT.FA_NR%TYPE,
  po_AGTYPAfter      OUT        SAMP_MAT.AGTYP%TYPE,
  po_QPOStepIDAfter  OUT        SAMP_MAT.QPOStepID%TYPE,
  po_AnlageAfter     OUT        SAMP_MAT.ANLAGE%TYPE
  );


-- ===========================================================================
--
-- PROCEDURE:   checkDimensions - DEPRECATED (use new version below)
--
-- DESCRIPTION: check sample dimensions against material dimensions
--
-- HISTORY:     spo  10.09.15 created
--              spo  2020/06/22  this version is now DEPRECATED
--
-- EXCEPTION:   PES / IllSampLength, IllSampWidth, IllSampWeight
--
-- ===========================================================================
PROCEDURE checkDimensions(
  pi_SampMatRec    IN       SAMP_MAT%ROWTYPE
);


-- ===========================================================================
--
-- PROCEDURE:   checkDimensions
--
-- DESCRIPTION: check sample dimensions against material dimensions
--              when the check fails, an warning message is written to GLO_LOG
--              the message is returned, so it can be used in confirmation screen
--              Optionally exception is raised
--
-- HISTORY:     spo  2020/06/22 created
--
-- EXCEPTION:   PES / IllSampLength, IllSampWidth, IllSampWeight
--
-- ===========================================================================
PROCEDURE checkDimensions(
  pi_SampMatRec    IN       SAMP_MAT%ROWTYPE,
  po_ErrMessage       OUT   gloLog.typText,
  pi_Raise         IN       BOOLEAN DEFAULT FALSE
);

-- ===========================================================================
END kmpSampPrj;



