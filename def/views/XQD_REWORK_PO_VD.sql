CREATE OR REPLACE FORCE VIEW XQD_REWORK_PO_VD AS
SELECT
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XQD_REWORK_PO_VD
--
-- DESCRIPTION: project specific view for QD rework PO info.
--
-- HISTORY:     zliu 2023-12-06 created
--              vp   2025-10-15, Need to change TP_XXX parameters for CP_XXX
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-15 11:37:38 +0530 #$ $Revision: 29126 $
--
-- ===========================================================================
  M.ME_ID,
  FAG.OUTWEIGHTMAX OUTWEIGHTMAX, 
  FAG.OUTWEIGHTMIN OUTWEIGHTMIN,
  kmpQMQDPrx.getPoCharValue(MPO.FA_NR, 'ABS_MIN_WEIGHT').NVALUE AS ABS_MIN_WEIGHT,
  CASE NVL(kmpQMQDPrx.getPoCharValue(MPO.FA_NR, 'CP_EDGETRIMMEDINLASTTOOLCD').CVALUE,   --MESSE-811
           kmpQMQDPrx.getPoCharValue(MPO.FA_NR, 'TP_EDGETRIMMEDINLASTTOOLCD').CVALUE)
    WHEN 'IMP' THEN 'S'
    WHEN NULL THEN NULL
    ELSE 'N' END AS EDGE_TRIM,
  kmpQMQDPrx.getPoCharValue(MPO.FA_NR, 'FECSEMCO' ).CVALUE AS ENGAGEMENT_WEEK 
  FROM MAT M
      LEFT JOIN  FAU PO ON M.FA_NR = PO.FA_NR
      LEFT JOIN  FAU MPO ON PO.MASTERPOID = MPO.FA_NR
      LEFT JOIN  FAG ON FAG.FA_NR = MPO.FA_NR 
                    AND FAG.AG_ID = entERPPOStepPESPrj.getLastProductionStep(MPO.FA_NR);
/
COMMENT ON TABLE XQD_REWORK_PO_VD IS 'project specific view for QD rework PO info.';
/
--COMMENT ON COLUMN XQD_REWORK_PO_VD.%column_name% IS '%column-description%'
--/
/
DECLARE
  vObjName DD_Obj.ObjName%TYPE := 'XQD_REWORK_PO_VD' ;
  vTables  VARCHAR2(200):= 'MAT';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    --pi_entityName   => vObjName,
    pi_tableComment => 'project specific view for QD rework PO info.',
    pi_DDSystem     => 'PRJ-GUI',
    pi_PKList       => 'ME_ID');
  COMMIT;
END;
/

-- final NOP command
BEGIN 

  UPDATE DD_ATTR SET DISPLAYLEN = 10 WHERE OBJNAME = 'XQD_REWORK_PO_VD' 
  AND ATTRNAME IN('OUTWEIGHTMAX', 'OUTWEIGHTMIN', 'ABS_MIN_WEIGHT');

	kmpddgenonl.fillDDOnlTabs('XQD_REWORK_PO_VD');

  COMMIT;

END;
/
