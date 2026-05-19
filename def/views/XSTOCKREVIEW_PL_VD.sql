--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XSTOCKREVIEW_PL_VD
--
-- DESCRIPTION: View to to store stock review data
--
-- HISTORY:     msarkar      created 2025-03-24
--
-- (PRJ) last update $Author: msarkar $ $Date:: 2025-07-18 16:38:27 +0530 #$ $Revision: 24712 $
--
-- =========================================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW XSTOCKREVIEW_PL_VD
AS
	SELECT 
	  M.BEZEICHNUNG CoilID,
	  CASE WHEN SUBSTR(M.BEZEICHNUNG, 2, 1) = 'Z' THEN 'Asturias'
      ELSE 'Sestao' END Origin,
	  M.GRADE CoilGrade,
	  M.DEFECTINFO Defect_List,
	  M.BREITE Width,
	  M.DICKE Thickness,
	  M.GEW Weight,
    M.INNENDM InternalDIameter,
    M.DIAGONALE ExternalDiameter,
    L.FELDBEZ Location,
    T.ORDERID CustomerOrder,
    PGZ.PG_ID Program,
    PGZ.LFD_ZEILE_SUB ProgramOrder,
	  (SELECT CVALUE FROM POCHAR WHERE CHARNAME = 'CP_INSIDEDIAMCD' AND POID = M.FA_NR) ExpectedInputDiameter,
    CASE WHEN EXISTS(SELECT METYP FROM MATEREIGNIS WHERE MATBEZEICHNUNG = M.BEZEICHNUNG AND METYP = 'Anbinden') THEN 'Y' 
      ELSE 'N' END CoilReappliedToDifferentOrder,
    CASE WHEN (SELECT CVALUE FROM POCHAR WHERE CHARNAME = 'CP_STGRNAME' AND POID = M.FA_NR) = 'IMP' THEN 'Y'
      ELSE 'N' END PlannedEdgeTrimming,
    CASE WHEN (SELECT CVALUE FROM POCHAR WHERE CHARNAME = 'IN_COIL_ACTIONS' AND POID = M.FA_NR) IN (2, 6) THEN 'Y'
      ELSE 'N' END UnPlannedEdgeTrimming,
    entMatPrx.getOilingCode(M.ME_ID) OilInProgram,
    TO_CHAR(entMatPrx.getProductionDate(M.ME_ID), 'DD-MON-YYYY') ManufacturedDate,
    CASE WHEN ((entMatPrx.isQualityFlagMarkedCHAR(M.ME_ID)) = 'TRUE' AND (gloTime.getDiff(entMatPrx.getProductionDate(M.ME_ID),sysdate) / 3600) > 72) THEN 'Accepted' 
      WHEN (M.KZGESPERRT) = 'N' THEN 'Pending' 
      ELSE 'Other' END KLIP_Availability,
    TRUNC(gloTime.getDiff(entMatPrx.getProductionDate(M.ME_ID),sysdate) / 3600) CALC_Hours_since_HR,
    CASE WHEN EXISTS(SELECT BEREICH FROM MATEREIGNIS WHERE MATBEZEICHNUNG = M.BEZEICHNUNG AND BEREICH = 'EXT') THEN 'Y' 
      ELSE 'N' END CALC_ReprocessedOutside,
    CASE WHEN FV.ANLAGE = 'SE-CR-PCL1' THEN 'PKL AMS'
      WHEN FV.ANLAGE = 'AS-CR-PCL1' THEN 'External Pickling (Basauri)' 
      ELSE 'Other' END CALC_PlaceToBeProcess,
    CASE WHEN PGZ.PG_ID IS NOT NULL THEN '4'
      ELSE '8' END SCHEDULE_FLAG
      
	  FROM MAT M
      JOIN FAG FG ON M.FA_NR = FG.FA_NR AND M.AG_ID = FG.AG_ID AND FG.AGTYP = 'PL'
      JOIN FAGVP FV ON M.FA_NR = FV.FA_NR AND M.AG_ID = FV.AG_ID
      LEFT OUTER JOIN LAGER L ON M.ME_ID = L.ME_ID
      LEFT OUTER JOIN FAU F ON M.FA_NR = F.FA_NR
      LEFT OUTER JOIN TAP T ON F.AU_NR = T.AU_NR AND F.TAPVERSION = T.TAPVERSION
      LEFT OUTER JOIN PGZ ON M.ME_ID = PGZ.ME_ID AND PGZ.SYS_KZ = 'A' AND PGZ.PGZTYP = 'M'
/

DECLARE
	vObjName dd_obj.objname%TYPE := 'XSTOCKREVIEW_PL_VD';
	vTables VARCHAR2 (200) := 'MAT,FAG,FAGVP,LAGER,FAU,TAP,PGZ';
 
BEGIN
	kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'COILID');

  UPDATE DDGUI_ATTR SET FOREIGNKEY = 'PRJ-GUI::XSTOCKREVIEW_SUMMARY_PL_VD|SEQUENCE' WHERE OBJNAME = 'XSTOCKREVIEW_PL_VD' AND ATTRNAME = 'SCHEDULE_FLAG';
  UPDATE DDGUI_ATTR SET FOREIGNKEY = 'PRJ-GUI::XSTOCKREVIEW_ACTIVE_PRGS_PL_VD|PROGRAM_NAME' WHERE OBJNAME = 'XSTOCKREVIEW_PL_VD' AND ATTRNAME = 'PROGRAM';

	kmpddgenonl.fillDDOnlTabs('XSTOCKREVIEW_PL_VD');
	COMMIT;
END;
/