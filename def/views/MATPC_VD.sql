CREATE OR REPLACE FORCE VIEW MATPC_VD AS
SELECT
-- =========================================================================
--
-- Copyright (C) 2011 PSI Metals
--
-- VIEW:        MATPC_VD
--
-- DESCRIPTION: DB View for materials in production control dialog  .
--
-- HISTORY:     vmentzner 2011-03-15 created
--
-- (PRJ) last update $Author: mani.saxena $ $Date:: 2025-06-17 13:20:23 +0530 #$ $Revision: 22664 $
-- (STD) last update #Author: sjabin # #Date:: 2019-05-09 07:36:08 +0200 ## #Revision: 157331 #
--
-- =========================================================================
    M.*,
    DECODE (NVL(M.LAENGE,0),0 ,NULL, M.GEW / M.LAENGE * 1000) WeightPerMeter,
    FAG.AGTYP,
    ProxyPOStep.AGTYP AS ProxyPOStepType,
    FAG.QPOSTEPID,
--  L.HALLEBEZ,
    L.FELDBEZ,
    L.REIHEBEZ,
    L.PLATZBEZ,
    L.LVU,
    L.LVO,
    L.KOORX,
    L.LAGENR,
    L.LOCATIONID LOCATION,
    L.LOCATIONDISPTEXT,
    L.DTERFASST LAGERDTERFASST,
    L.PIL,
    L.KOORY,
    L.KOORZ,
    L.DTBEWEGT,
    F.AUFTRAGSART,
    F.F_STATUS,
    F.AU_NR,
    F.UPOS_NR,
    F.TAPVERSION,
    F.ERPFA_NR,
    F.DTERPEMPFANGEN,
    F.KUNDENNR,
    F.KUNDENTEXT,
    F.EGEW_SOLL,
    F.AGEW_SOLL,
    F.EGEW_IST,
    F.AGEW_IST,
    F.PRIO,
    F.FAU_ST_ID,
    F.FAU_ST_VERSION,
    F.FA_TYP,
    F.AKTION_ID,
    F.TERMIN_BEGINN_SOLL,
    F.TERMIN_FL_SOLL,
    F.AGGR_TYP,
    F.AGGREGATION,
    F.INAGGREGATION,
    F.MASTERPOID,
    LOT.LOTNAME,
    (dlgQMViewsPESPrj.getDefectCount2Mat(M.ME_ID)) DEFCNT,
    (SELECT COUNT(*)
    FROM Samp_Mat
    Where Samp_Mat.Reftype = 'MAT'
          AND SAMP_MAT.REFKEY= M.ME_ID
          AND SAMP_MAT.SYS_KZ = 'A'
          AND SAMP_MAT.INSTRTYPE = 'SAMPLE'
          AND SAMP_MAT.SAMP_FLAG <> 'V' -- omit virtual samples
    ) SAMPLECNT,
    (SELECT COUNT(*)
    FROM INSPECTIONLOT, QMTESTLOT
    Where M.ME_ID = QMTESTLOT.MATID
          AND QMTESTLOT.MATREFTYPE = 'MAT'
          AND INSPECTIONLOT.INSPECTIONLOTID = QMTESTLOT.INSPECTIONLOTID
          AND INSPECTIONLOT.SYS_KZ = 'A'
          AND INSPECTIONLOT.INSPECLOTTYPE IN ('TEST', 'QD')
    ) INSPECTLOGCNT,
    CAST (DLGQMREWORKPESPRJ.getReworkStatus(M.ME_ID) AS VARCHAR2(30)) REWORK_STATUS,
    CAST (DECODE(M.TmpReworkPOId, NULL, NULL,
           (SELECT ReworkType FROM fau_st
            WHERE fau_st_id=M.TmpReworkPOId AND fau_st_version=1)) AS VARCHAR2(2))  REWORKTYPE,
    kmpQMQDPrx.getPendingQDState(M.ME_ID) PendingQDState,  -- project specific
    XMAT_QD.QDCODE,
    'QMJ_ACTIONCODES' QDACTIONCODEGROUP,
    kmpQMQDPrx.getQDILotStatus(M.ME_ID) QDSTATUS,
    kmpQMDefectsPesPrx.getDefectRemarks(M.ME_ID) DefectRemarks,
    M.BEZEICHNUNG BEZEICHNUNG_WILD
	FROM MAT M
	LEFT JOIN LAGER L ON L.ME_ID = M.ME_ID
	LEFT JOIN FAU F ON F.FA_NR = CASE WHEN M.P_STATUS = 'AU' AND M.SYS_KZ = 'D' THEN M.FA_NRIST 
								 ELSE M.FA_NR END
	LEFT JOIN FAG ON FAG.FA_NR = CASE WHEN M.P_STATUS = 'AU' AND M.SYS_KZ = 'D' THEN M.FA_NRIST 
								 ELSE M.FA_NR END AND FAG.AG_ID = M.AG_ID
	LEFT JOIN FAG ProxyPOStep ON M.PROXYPOID = ProxyPOStep.FA_NR AND M.PROXYPOSTEPID = ProxyPOStep.AG_ID
	LEFT JOIN LOT ON LOT.LOTID = M.LOTID
	LEFT JOIN XMAT_QD ON M.ME_ID = XMAT_QD.ME_ID
	WHERE (M.P_STATUS IN ('PR','VE')
	  AND entMatFehlerPrx.checkDefectsInRange(M.ME_ID, gloEnv.getPar('DefectTypeRange')) = 'Y'
	  AND (M.SYS_KZ = 'A' OR M.P_STATUS = 'VE')
	  AND M.TYP = 'RG'
	  AND NVL(M.KZSIM, 'N') = 'N')
	OR (M.P_STATUS = 'AU' AND M.SYS_KZ='D');
/

COMMENT ON TABLE MATPC_VD  IS 'material overview for standard dialog Production control'
/

COMMENT ON COLUMN MATPC_VD.DEFCNT IS
'Number of errors for this material ## Anzahl der Fehler für dieses Material'
/
COMMENT ON COLUMN MATPC_VD.SAMPLECNT IS
'Number of samples for this material ## Anzahl der Proben für dieses Material'
/
COMMENT ON COLUMN MATPC_VD.INSPECTLOGCNT IS
'Number of inspection lots for this material ## Anzahl der Prüfpunkte für dieses Material'
/
COMMENT ON COLUMN MATPC_VD.WEIGHTPERMETER IS
'MAT: Relation between weight and length ## Bziehung zwischen Gewicht und Laenge'
/
COMMENT ON COLUMN MATPC_VD.REWORKTYPE IS
'FAU_ST: Type of rework, used to select template entries for different use cases (i.e. CR=Conditional Release, RW=Rework) and control visibility of characteristics'
/

DECLARE
vObjName dd_obj.objname%type:= 'MATPC_VD' ;
vTables varchar2(200):= 'MAT,FAG,LAGER,FAU,LOT,XMAT_QD,INSPECTIONLOT';

BEGIN
  gloGen.GenViewComments(vObjName, vTables);

  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PES-S-GUI',
    pi_PKList       => 'ME_ID' );
  COMMIT;
END;
/
BEGIN 

  UPDATE DD_ATTRTEXT SET DISPLAYNAMELONG = 'Local Ident', DISPLAYNAMESHORT = 'Local Ident'
    WHERE OBJNAME = 'MATPC_VD' AND ATTRNAME = 'BEZEICHNUNG_WILD';     

  UPDATE DD_ATTR SET DISPLAYLEN = 10 WHERE OBJNAME = 'MATPC_VD' AND ATTRNAME = 'BEZEICHNUNG_WILD';

	kmpddgenonl.fillDDOnlTabs('MATPC_VD');
	COMMIT;
END;
/




