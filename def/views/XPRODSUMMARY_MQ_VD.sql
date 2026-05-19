--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XPRODSUMMARY_MQ_VD
--
-- DESCRIPTION: View to to store production summary MQ data
--
-- HISTORY:     Mani Saxena      created 2025-05-23
--
-- =========================================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW XPRODSUMMARY_MQ_VD AS 
  SELECT 
      'TOTAL' AS MAQUILA_SUMMARY,
      COUNT(COILID) TOTAL_No_Coils,
      NVL(SUM(COIL_WEIGHT), 0) TOTAL_Tons,
      --ROUND(1000*(NVL(ROUND(SUM(MOTHERCOIL_WEIGHT) / SUM(COIL_WEIGHT), 2), 0)),3) TOTAL_Yield, 
      ROUND(1000*(NVL(ROUND(SUM(MOTHERCOIL_WEIGHT)/SUM(CASE WHEN COIL_WEIGHT=0 THEN 1000*MOTHERCOIL_WEIGHT ELSE COIL_WEIGHT END),2),0)),3) TOTAL_Yield,
      DATE_1
    FROM XPRODSUMMARY_VD
    WHERE EXT_CHECK = 'Y' 
    GROUP BY DATE_1
    ORDER BY 
        CASE WHEN MAQUILA_SUMMARY = 'TOTAL' THEN 1 END,
        MAQUILA_SUMMARY
/		


DECLARE
	vObjName dd_obj.objname%TYPE := 'XPRODSUMMARY_MQ_VD';
	vTables VARCHAR2 (200) := 'XPRODSUMMARY_VD';
 
BEGIN
	kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'MAQUILA_SUMMARY,DATE_1');
   
    UPDATE DD_ATTR SET DATATYPE = 'DATE', DATALENABS = NULL, DATALENNUM = NULL, DISPLAYLEN = NULL, 
    DISPLAYFORMAT = 'fmtDisplay=dtShort fmtEdit=dtShort' 
    WHERE OBJNAME = 'XPRODSUMMARY_VD' AND ATTRNAME = 'DATE_1';
    
	kmpddgenonl.fillDDOnlTabs('XPRODSUMMARY_MQ_VD');
	COMMIT;
END;
/