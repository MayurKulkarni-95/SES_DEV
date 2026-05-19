--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XSTOCKREVIEW_SUMMARY_TL_VD
--
-- DESCRIPTION: View to store stock review summary data for rework
--
-- HISTORY:     msarkar      created 2025-04-28
--
-- (PRJ) last update $Author: msarkar $ $Date:: 2025-07-18 16:38:27 +0530 #$ $Revision: 24712 $
--
-- =========================================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW XSTOCKREVIEW_SUMMARY_TL_VD
AS
	SELECT Summary, TOTAL_No_Coils, TOTAL_Tons, Sestao_No_Coils, Sestao_Tons, SEQUENCE
    FROM 
	  (SELECT
        1 Sequence,
        'Available Coils for Tension Levelling' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils ,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE CALC_PlaceToBeProcess = 'PKL AMS'
        
      UNION
      
	  SELECT
        2 Sequence,
        '- Quality Pending Coils' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils ,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE KLIP_Availability = 'Pending' AND CALC_PlaceToBeProcess = 'PKL AMS'
        
      UNION
	  
	  SELECT
        3 Sequence,
        '- Quality Accepted Coils' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils ,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE KLIP_Availability = 'Accepted' AND CALC_PlaceToBeProcess = 'PKL AMS'
        
      UNION
	  
      SELECT
        4 Sequence,
        'With Scheduling' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NOT NULL
        
      UNION
        
      SELECT
        5 Sequence,
        '- Expected Output Internal Diameter: 508 mm' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NOT NULL AND ExpectedInputDiameter = 508
        
      UNION
        
      SELECT
        6 Sequence,
        '- Expected Output Internal Diameter: 610 mm' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NOT NULL AND ExpectedInputDiameter = 610
        
      UNION
        
      SELECT
        7 Sequence,
        '- Expected Output Internal Diameter: 760 mm' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NOT NULL AND ExpectedInputDiameter = 760
        
      UNION
        
      SELECT
        8 Sequence,
        'Without Scheduling' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NULL
        
      UNION
        
      SELECT
        9 Sequence,
        '- Expected Output Internal Diameter: 508 mm' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NULL AND ExpectedInputDiameter = 508
        
      UNION
        
      SELECT
        10 Sequence,
        '- Expected Output Internal Diameter: 610 mm' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NULL AND ExpectedInputDiameter = 610
        
      UNION
        
      SELECT
        11 Sequence,
        '- Expected Output Internal Diameter: 760 mm' Summary,
        COUNT(CoilID) TOTAL_No_Coils,
        NVL(SUM(Weight), 0) TOTAL_Tons,
        COUNT(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN CoilID END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN CoilID IN ('Sestao') AND CALC_Hours_since_HR > 72 THEN Weight ELSE 0 END), 0) Sestao_Tons
        FROM XSTOCKREVIEW_TL_VD WHERE Program IS NULL AND ExpectedInputDiameter = 760)
	    
	ORDER BY Sequence
/


DECLARE
	vObjName dd_obj.objname%TYPE := 'XSTOCKREVIEW_SUMMARY_TL_VD';
	vTables VARCHAR2 (200) := 'XSTOCKREVIEW_TL_VD';
 
BEGIN
	kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'SEQUENCE');
   
	kmpddgenonl.fillDDOnlTabs('XSTOCKREVIEW_SUMMARY_TL_VD');
	COMMIT;
END;
/