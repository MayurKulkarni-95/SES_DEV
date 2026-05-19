CREATE OR REPLACE FORCE VIEW DEMANDITEMPOS_DM_VD AS
SELECT
-- =========================================================================
--
-- Copyright (C) 2013 PSI Metals
--
-- VIEW:        DEMANDITEMPOS_DM_VD
--
-- DESCRIPTION:
--
-- HISTORY:     Lx  06-14-2013 created
--
-- (PRJ) last update $Author: rsalt $ $Date:: 2023-10-25 12:30:56 +0530 #$ $Revision: 1300 $
-- (STD) last update #Author: lkaiserova # #Date:: 2019-05-21 11:52:34 +0200 ## #Revision: 41785 #
--
-- =========================================================================
  TAUP.*,
  CAST('N' AS VARCHAR2(1)) FlagOrderEntry,  -- not yet implemented in java
  TAP.ORDERID,
  WIP.WEIGHTWIP,
  FGS.WEIGHTFGSTOCK,
  FGD.WEIGHTDELIVERED,
  CASE WHEN WIP.WEIGHTWIP < TAUP.GEWICHT_MIN THEN 'NC' --	The total allocated coil weight is less than the lower tolerance of the target weight. 
  WHEN WIP.WEIGHTWIP > TAUP.GEWICHT_MAX THEN 'EX' --	The total allocated coil weight is greater than the upper tolerance of the target weight.
  ELSE 'CP'
  END XCOMPLETIONSTATUS

FROM
  TAUP, TAP,
  ( SELECT FAU.AU_NR, FAU.TAPVERSION, FAU.UPOS_NR, SUM(MAT.GEW) AS WEIGHTWIP
    FROM MAT, FAU
    WHERE MAT.FA_NR = FAU.FA_NR
      AND FAU.AU_NR IS NOT NULL
    GROUP BY FAU.AU_NR, FAU.TAPVERSION, FAU.UPOS_NR
  ) WIP,
  ( SELECT FAU.AU_NR, FAU.TAPVERSION, FAU.UPOS_NR, SUM(MAT.GEW) AS WEIGHTFGSTOCK
    FROM MAT, FAU
    WHERE FAU.FA_NR = MAT.FA_NRIST
      AND FAU.AU_NR IS NOT NULL
    GROUP BY FAU.AU_NR, FAU.TAPVERSION, FAU.UPOS_NR
  ) FGS,
  ( SELECT FAU.AU_NR, FAU.TAPVERSION, FAU.UPOS_NR, SUM(MAT.GEW) AS WEIGHTDELIVERED
    FROM MAT, FAU
    WHERE MAT.P_STATUS = 'AU'
      AND FAU.FA_NR = MAT.FA_NRIST
      AND FAU.AU_NR IS NOT NULL
    GROUP BY FAU.AU_NR, FAU.TAPVERSION, FAU.UPOS_NR
  ) FGD
WHERE 1=1
  AND TAUP.AU_NR = TAP.AU_NR
  AND TAUP.TAPVERSION = TAP.TAPVERSION
  AND TAUP.DEMANDTYPE NOT IN ('FORECAST')  -- TODO: replace "NOT IN" by VLORDERTYPE.FlagShowInDemandMonitor
  AND TAUP.AU_NR = WIP.AU_NR (+)
  AND TAUP.TAPVERSION = WIP.TAPVERSION (+)
  AND TAUP.UPOS_NR = WIP.UPOS_NR (+)
  AND TAUP.AU_NR = FGS.AU_NR (+)
  AND TAUP.TAPVERSION = FGS.TAPVERSION (+)
  AND TAUP.UPOS_NR = FGS.UPOS_NR (+)
  AND TAUP.AU_NR = FGD.AU_NR (+)
  AND TAUP.TAPVERSION = FGD.TAPVERSION (+)
  AND TAUP.UPOS_NR = FGD.UPOS_NR (+)
;

COMMENT ON TABLE DEMANDITEMPOS_DM_VD
  IS 'DM: Demand item position (delivery, TAUP)';

DECLARE
  vObjName  dd_obj.objname%type := 'DEMANDITEMPOS_DM_VD' ;
  vTables   varchar2(200) := 'TAUP TAP';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'DM-GUI',
    pi_PKList       => 'AU_NR,TAPVERSION,UPOS_NR');
  
  MERGE INTO DD_OBJ
    USING DUAL
      ON (DD_OBJ.OBJNAME = 'DEMANDITEMPOS_DM_A2C_VD' AND DD_OBJ.DDSYSTEM = 'PRJ-GUI')
  WHEN NOT MATCHED THEN
    INSERT (OBJNAME, OBJNAMEREF, OBJTYPE, DESCRIPTION, TBLNAME, DDSYSTEM, FLAGISRESTRICTED, FLAGISCUSTOMIZED, FLAGISACTIVE)
    VALUES ('DEMANDITEMPOS_DM_A2C_VD', 'DEMANDITEMPOS_DM_VD', 'VIEW', 'Sales Order Item Position', 'DEMANDITEMPOS_DM_VD', 'PRJ-GUI', 'N', 'N', 'Y');

  kmpDDGenOnl.fillDDOnlTabs('DEMANDITEMPOS_DM_A2C_VD');

  COMMIT;
END;
/
