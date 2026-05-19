--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XPRODSUMMARY_VD
--
-- DESCRIPTION: View to to store production summary data
--
-- HISTORY:     Mani Saxena     created 2025-05-26
--
-- =========================================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW XPRODSUMMARY_VD AS 
SELECT
XPS.BEZEICHNUNG COILID, 
XPS.XHRCOILID MOTHER_COIL_ID,
NVL((SELECT L2COILID FROM XMATIDXREF WHERE BEZEICHNUNG=XPS.BEZEICHNUNG),XPS.BEZEICHNUNG) L2_COILID,
(SELECT SUM(GEWICHT) FROM PGZ WHERE ME_ID IN (SELECT ME_ID FROM MAT WHERE BEZEICHNUNG=XPS.XHRCOILID)) MOTHERCOIL_WEIGHT,
NVL((SELECT NVALUE FROM MATCHAR WHERE ME_ID = XPS.ME_ID AND CHARNAME = 'CHILD_COIL_WEIGHT'),XPS.GEW) COIL_WEIGHT,
(SELECT AGTYP FROM FAG WHERE FA_NR=XPS.FA_NR AND AG_ID IN (SELECT MAX(AG_ID) FROM FAG WHERE FA_NR=XPS.FA_NR
 AND AG_ID<=(SELECT AG_ID FROM FAG WHERE FA_NR=XPS.FA_NR AND AG_ID=XPS.AG_ID) AND AGTYP IN ('PL', 'TL', 'REP') ) )  OPERATION_TYPE,
XPS.PGZ_AENDDATUM DATE_1,
CASE WHEN TO_CHAR(XPS.PGZ_AENDDATUM,'HH24') BETWEEN '06' AND '13' THEN 'SHIFT_1 (6:00-14:00)' 
     WHEN TO_CHAR(XPS.PGZ_AENDDATUM,'HH24') BETWEEN '14' AND '21' THEN 'SHIFT_2 (14:00-22:00)' 
     WHEN TO_CHAR(XPS.PGZ_AENDDATUM,'HH24') BETWEEN '22' AND '23' THEN 'SHIFT_3 (22:00-06:00)' 
     WHEN TO_CHAR(XPS.PGZ_AENDDATUM,'HH24') BETWEEN '00' AND '05' THEN 'SHIFT_3 (22:00-06:00)' 
     ELSE NULL END AS CALC_SHIFT,     
ROUND(1000*((SELECT SUM(GEWICHT) FROM PGZ WHERE ME_ID IN 
     (SELECT ME_ID FROM MAT WHERE BEZEICHNUNG=XPS.XHRCOILID))/
      CASE WHEN NVL((SELECT NVALUE FROM MATCHAR WHERE ME_ID = XPS.ME_ID AND CHARNAME = 'CHILD_COIL_WEIGHT'),XPS.GEW)=0 THEN 1000*(SELECT SUM(GEWICHT) FROM PGZ WHERE ME_ID IN (SELECT ME_ID FROM MAT WHERE BEZEICHNUNG=XPS.XHRCOILID)) 
           ELSE NVL((SELECT NVALUE FROM MATCHAR WHERE ME_ID = XPS.ME_ID AND CHARNAME = 'CHILD_COIL_WEIGHT'),XPS.GEW) 
           END),3) CALC_YIELD,
CASE WHEN EXISTS (SELECT 1 FROM MATEREIGNIS WHERE BEREICH = 'EXT' AND ME_ID = XPS.ME_ID) THEN 'Y' ELSE 'N' END AS EXT_CHECK
FROM (
SELECT XYZ.*,PGZ.AENDDATUM PGZ_AENDDATUM,PGZ.GEWICHT PGZ_GEWICHT FROM (
SELECT ABC.*,PGZA.ME_ID PGZA_ME_ID, PGZA.AG_ID_TGT,PGZA.PG_ID,PGZA.LFD_ZEILE,PGZA.LFD_ZEILE_SUB,PGZA.GEWICHT PGZA_GEWICHT
FROM (
SELECT M.ME_ID,M.BEZEICHNUNG,M.FA_NR,M.AG_ID,M.XHRCOILID,M.GEW
FROM (
   SELECT DISTINCT
       M.*,
       ME.ANLAGE,
       L.FELDBEZ, L.REIHEBEZ, L.PLATZBEZ, L.LAGENR,
       L.LOCATIONID,
       L.LOCATIONDISPTEXT
       --LINE.ID LINECONTEXT
     FROM 
          ANLAGE A,
          LAGER L,
          MAT M,
          MATEREIGNIS ME,
          FAG FAG
    WHERE ( 
            ( --case for standard lines
              --material in FELDBEZABGANG of the line
              A.ANLAGE = 'SE-CR-PCL1' AND
               NVL(A.PROXYUSAGE,'STANDARD') IN ('STANDARD')
              AND L.FELDBEZ = A.FELDBEZABGANG
              AND M.DTEINGESETZT IS NULL        --exclude material already recharged into line
              AND M.DTCHARGEDPROXYLINE IS NULL  --belongs to MAT filtering below
              -- These ligns are managed in subsequent conditions
              AND A.ANLAGE NOT IN ('SE-RP-PAL', 'SE-WH-WHS', 'AS-RP-INL1', 'AS-CR-PCL1')
            )           
            OR
            ( -- Case for Basauri, where output location is the same for Pickling and Repairing
              A.ANLAGE = 'SE-CR-PCL1' AND
               NVL(A.PROXYUSAGE,'STANDARD') IN ('STANDARD')
              AND L.FELDBEZ = A.FELDBEZABGANG
              AND M.DTEINGESETZT IS NULL        --exclude material already recharged into line
              AND M.DTCHARGEDPROXYLINE IS NULL  --belongs to MAT filtering below              
              AND A.ANLAGE = ME.ANLAGE
              AND ((A.ANLAGE = 'AS-CR-PCL1' AND FAG.AGTYP = 'PL')
                   OR (A.ANLAGE = 'AS-RP-INL1' AND FAG.AGTYP = 'REP'))
            )
            OR
            ( -- Case for warehouse and packing line, where the output location is the same as input location:
              -- we just show all the coils that have gone through that line right now (latest PO step)
            A.ANLAGE = 'SE-CR-PCL1' AND
               A.ANLAGE = ME.ANLAGE
              AND A.ANLAGE IN ('SE-RP-PAL', 'SE-WH-WHS')
            )
          )
      AND M.ME_ID = L.ME_ID
      AND M.P_STATUS = 'PR'
      AND M.SYS_KZ !='D'
      AND ME.EREIGNISID(+) = M.EREIGNISIDLASTPRODUCTION
      AND FAG.FA_NR(+) = ME.FA_NR AND FAG.AG_ID(+) = ME.AG_ID
    ) M,    
    FAG,
    FAG ProxyPOStep,
    PRODUCTIONJOURNAL PJ
WHERE FAG.FA_NR(+) = M.FA_NR
  AND FAG.AG_ID(+) = M.AG_ID
  AND ProxyPOStep.FA_NR(+) = M.PROXYPOID
  AND ProxyPOStep.AG_ID(+) = M.PROXYPOSTEPID
  -- also displaced material is after line, careful with PJ
  AND PJ.EREIGNISIDPRODUCTION(+) = M.EREIGNISIDLASTPRODUCTION
  -- only PJ of material produced at this line
  -- AND PJ.ANLAGE(+) = M.ANLAGE
-- PBT_PSIMETALSPES-4729: last produced mat on top
--ORDER BY PJ.DTENDE DESC;
) ABC --LEFT JOIN PGZA ON (ABC.ME_ID = PGZA.ME_ID
      --AND PGZA.AENDDATUM = (SELECT MAX(P2.AENDDATUM) FROM PGZA P2 WHERE P2.ME_ID = PGZA.ME_ID)  )
      LEFT JOIN (SELECT P1.* FROM PGZA P1 WHERE P1.AENDDATUM = (
                 SELECT MAX(P2.AENDDATUM)FROM PGZA P2 WHERE P2.ME_ID = P1.ME_ID) ) PGZA ON (ABC.ME_ID = PGZA.ME_ID)
) XYZ LEFT JOIN PGZ  ON (PGZ.PG_ID = XYZ.PG_ID  AND PGZ.LFD_ZEILE = XYZ.LFD_ZEILE AND PGZ.LFD_ZEILE_SUB = XYZ.LFD_ZEILE_SUB
      ) 
) XPS
/

DECLARE
  vObjName dd_obj.objname%TYPE := 'XPRODSUMMARY_VD';
  vTables VARCHAR2 (200) := 'PGZA,MAT,PGZ,FAG';
 
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'COILID,DATE_1');
 
    UPDATE DDGUI_ATTR SET FOREIGNKEY = 'PRJ-GUI::XPRODSUMMARY_VD|DATE_1' WHERE OBJNAME = 'XPRODSUMMARY_VD' AND ATTRNAME = 'DATE_1';

    UPDATE DD_ATTR SET DATATYPE = 'DATE', DATALENABS = NULL, DATALENNUM = NULL, DISPLAYLEN = NULL, 
    DISPLAYFORMAT = 'fmtDisplay=dtShort fmtEdit=dtShort' 
    WHERE OBJNAME = 'XPRODSUMMARY_VD' AND ATTRNAME = 'DATE_1';

  kmpddgenonl.fillDDOnlTabs('XPRODSUMMARY_VD');
  COMMIT;
END;
/