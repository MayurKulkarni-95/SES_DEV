--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XSTOCKREVIEW_ACTIVE_PRGS_PL_VD
--
-- DESCRIPTION: View to to store stock review active programs data
--
-- HISTORY:     msarkar      created 2025-03-14
--
-- (PRJ) last update $Author: msarkar $ $Date:: 2025-07-18 16:38:27 +0530 #$ $Revision: 24712 $
--
-- =========================================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW XSTOCKREVIEW_ACTIVE_PRGS_PL_VD
AS
	  SELECT 
	  Program PROGRAM_NAME,
	  (SELECT COUNT(*)
	   FROM (
	  	 SELECT CoilID
	  	 FROM XSTOCKREVIEW_PL_VD 
	  	 WHERE Program = main.Program
	   )
	  ) AS No_Coils,
	  (SELECT SUM(Weight)
	   FROM (
	  	 SELECT Weight
	  	 FROM XSTOCKREVIEW_PL_VD 
	  	 WHERE Program = main.Program
	   )
	  ) AS Tons,
	  (SELECT LISTAGG(PlannedEdgeTrimming || ' (' || CNT || ')', ', ') 
	  		WITHIN GROUP (ORDER BY PlannedEdgeTrimming DESC)
	   FROM (
	  	 SELECT PlannedEdgeTrimming, COUNT(*) AS CNT
	  	 FROM XSTOCKREVIEW_PL_VD 
	  	 WHERE Program = main.Program
	  	 GROUP BY PlannedEdgeTrimming
	   )
	  ) AS PlannedEdgeTrimming_Summary,
	  (SELECT LISTAGG(UnPlannedEdgeTrimming || ' (' || CNT || ')', ', ') 
	  		WITHIN GROUP (ORDER BY UnPlannedEdgeTrimming DESC)
	   FROM (
	  	 SELECT UnPlannedEdgeTrimming, COUNT(*) AS CNT
	  	 FROM XSTOCKREVIEW_PL_VD 
	  	 WHERE Program = main.Program
	  	 GROUP BY UnPlannedEdgeTrimming
	   )
	  ) AS UnPlannedEdgeTrimming_Summary,
	  (SELECT LISTAGG(NVL(OILINPROGRAM, 'NULL') || ' (' || CNT || ')', ', ') 
	  		WITHIN GROUP (ORDER BY OILINPROGRAM)
	   FROM (
	  	 SELECT OILINPROGRAM, COUNT(*) AS CNT
	  	 FROM XSTOCKREVIEW_PL_VD 
	  	 WHERE Program = main.Program
	  	 GROUP BY OILINPROGRAM
	   )
	  ) AS OILINPROGRAM_Summary,
	  (SELECT LISTAGG(ROUND(NVL(ExpectedInputDiameter, 0), 2) || ' (' || CNT || ')', ', ') 
	  		WITHIN GROUP (ORDER BY ExpectedInputDiameter)
	   FROM (
	  	 SELECT ExpectedInputDiameter, COUNT(*) AS CNT
	  	 FROM XSTOCKREVIEW_PL_VD 
	  	 WHERE Program = main.Program
	  	 GROUP BY ExpectedInputDiameter
	   )
	  ) AS ExpectedInputDiameter_Summary,
	  NVL((SELECT CALC_REPROCESSEDOUTSIDE
	   FROM (
	  	 SELECT CALC_REPROCESSEDOUTSIDE, COUNT(*) AS CNT
	  	 FROM XSTOCKREVIEW_PL_VD 
	  	 WHERE Program = main.Program AND CALC_REPROCESSEDOUTSIDE = 'Y'
	  	 GROUP BY CALC_REPROCESSEDOUTSIDE
	   )
	  ), 'N') AS CoilsProcessedOutside,
	  NULL CUST_ORDER_PROG_Comments,
	  NULL Comments_for_Head_PKL
	  FROM (
	    SELECT Program, COUNT(*) AS COUNT_Value
	    FROM XSTOCKREVIEW_PL_VD WHERE Program IS NOT NULL
	    GROUP BY Program
	    ) main
	GROUP BY Program
/


DECLARE
	vObjName dd_obj.objname%TYPE := 'XSTOCKREVIEW_ACTIVE_PRGS_PL_VD';
	vTables VARCHAR2 (200) := 'XSTOCKREVIEW_PL_VD';
 
BEGIN
	kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'PROGRAM_NAME');
   
  UPDATE DDGUI_ATTR SET ISEDITABLE = 'Y' WHERE OBJNAME = 'XSTOCKREVIEW_ACTIVE_PRGS_PL_VD' AND ATTRNAME IN ('CUST_ORDER_PROG_COMMENTS', 'COMMENTS_FOR_HEAD_PKL');
	
	kmpddgenonl.fillDDOnlTabs('XSTOCKREVIEW_ACTIVE_PRGS_PL_VD');
	COMMIT;
END;
/