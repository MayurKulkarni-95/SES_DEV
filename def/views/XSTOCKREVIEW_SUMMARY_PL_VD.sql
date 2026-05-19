--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XSTOCKREVIEW_SUMMARY_PL_VD
--
-- DESCRIPTION: View to to store stock review summary data
--
-- HISTORY:     msarkar      created 2025-04-24
--
-- (PRJ) last update $Author: msarkar $ $Date:: 2025-07-18 16:38:27 +0530 #$ $Revision: 24712 $
--
-- =========================================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW XSTOCKREVIEW_SUMMARY_PL_VD
AS
	SELECT Summary, TOTAL_No_Coils, TOTAL_Tons, Sestao_No_Coils, Sestao_Tons, Asturias_No_Coils, Asturias_Tons, SEQUENCE
    FROM 
	  (SELECT
        1 SEQUENCE,
        'Available Coils for Pickling' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE CALC_PlaceToBeProcess = 'PKL AMS'
        
      UNION
        
      SELECT
        2 SEQUENCE,
        '- Quality Pending Coils for PKL AMS' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE KLIP_Availability = 'Pending' AND CALC_PlaceToBeProcess = 'PKL AMS'
      
      UNION
        
      SELECT
        3 SEQUENCE,
        '- Quality Accepted Coils' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE KLIP_Availability = 'Accepted'
        
      UNION
      
      SELECT
        4 SEQUENCE,
        'With Scheduling' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NOT NULL
        
      UNION
        
      SELECT
        5 SEQUENCE,
        '- Expected Output Internal Diameter: 508 mm' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NOT NULL AND ExpectedInputDiameter = 508
        
      UNION
        
      SELECT
        6 SEQUENCE,
        '- Expected Output Internal Diameter: 610 mm' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NOT NULL AND ExpectedInputDiameter = 610
        
      UNION
        
      SELECT
        7 SEQUENCE,
        '- Expected Output Internal Diameter: 760 mm' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NOT NULL AND ExpectedInputDiameter = 760
        
      UNION
        
      SELECT
        8 SEQUENCE,
        'Without Scheduling' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NULL
        
      UNION
        
      SELECT
        9 SEQUENCE,
        '- Expected Output Internal Diameter: 508 mm' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NULL AND ExpectedInputDiameter = 508
        
      UNION
        
      SELECT
        10 SEQUENCE,
        '- Expected Output Internal Diameter: 610 mm' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NULL AND ExpectedInputDiameter = 610
        
      UNION
        
      SELECT
        11 SEQUENCE,
        '- Expected Output Internal Diameter: 760 mm' Summary,
        COUNT(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Origin END) TOTAL_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao', 'Asturias') THEN Weight ELSE 0 END), 0) TOTAL_Tons,
        COUNT(CASE WHEN Origin IN ('Sestao') THEN Origin END) Sestao_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Sestao') THEN Weight ELSE 0 END), 0) Sestao_Tons,
        COUNT(CASE WHEN Origin IN ('Asturias') THEN Origin END) Asturias_No_Coils,
        NVL(SUM(CASE WHEN Origin IN ('Asturias') THEN Weight ELSE 0 END), 0) Asturias_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Program IS NULL AND ExpectedInputDiameter = 760)
	    
	ORDER BY SEQUENCE
/


DECLARE
	vObjName dd_obj.objname%TYPE := 'XSTOCKREVIEW_SUMMARY_PL_VD';
	vTables VARCHAR2 (200) := 'XSTOCKREVIEW_PL_VD';
 
BEGIN
	kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'SEQUENCE');
   
	kmpddgenonl.fillDDOnlTabs('XSTOCKREVIEW_SUMMARY_PL_VD');
	COMMIT;
END;
/