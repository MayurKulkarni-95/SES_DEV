--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XSTOCKREVIEW_ALARMS_PL_VD
--
-- DESCRIPTION: View to to store stock review alarms data
--
-- HISTORY:     msarkar      created 2025-04-22
--
-- (PRJ) last update $Author: msarkar $ $Date:: 2025-07-18 16:38:27 +0530 #$ $Revision: 24712 $
--
-- =========================================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW XSTOCKREVIEW_ALARMS_PL_VD
AS
	SELECT Alarms, TOTAL_CONFIRMED_No_Coils, TOTAL_CONFIRMED_Tons, TOTAL_ACCEPTED_CONFIRMED_No_Coils, TOTAL_ACCEPTED_CONFIRMED_Tons, TOTAL_PENDING_CONFIRMED_No_Coils, TOTAL_PENDING_CONFIRMED_Tons
    FROM 
	  (SELECT
        1 Sequence,
        'Excessive Input External Diameter (>2030 mm)' Alarms,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN KLIP_Availability END) TOTAL_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN Weight ELSE 0 END), 0) TOTAL_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted') THEN KLIP_Availability END) TOTAL_ACCEPTED_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted') THEN Weight ELSE 0 END), 0) TOTAL_ACCEPTED_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Pending') THEN KLIP_Availability END) TOTAL_PENDING_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Pending') THEN Weight ELSE 0 END), 0) TOTAL_PENDING_CONFIRMED_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE ExternalDiameter > 2030
        
      UNION
        
      SELECT
        2 Sequence,
        'Excessive Thickness (>4.1 mm)' Alarms,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN KLIP_Availability END) TOTAL_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN Weight ELSE 0 END), 0) TOTAL_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted') THEN KLIP_Availability END) TOTAL_ACCEPTED_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted') THEN Weight ELSE 0 END), 0) TOTAL_ACCEPTED_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Pending') THEN KLIP_Availability END) TOTAL_PENDING_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Pending') THEN Weight ELSE 0 END), 0) TOTAL_PENDING_CONFIRMED_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Thickness > 4.1
      
      UNION
        
      SELECT
        3 Sequence,
        'Excessive Weight (>30 tons)' Alarms,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN KLIP_Availability END) TOTAL_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN Weight ELSE 0 END), 0) TOTAL_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted') THEN KLIP_Availability END) TOTAL_ACCEPTED_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted') THEN Weight ELSE 0 END), 0) TOTAL_ACCEPTED_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Pending') THEN KLIP_Availability END) TOTAL_PENDING_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Pending') THEN Weight ELSE 0 END), 0) TOTAL_PENDING_CONFIRMED_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Weight > 30
        
      UNION
      
      SELECT
        4 Sequence,
        'Excessive Width (>1550)' Alarms,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN KLIP_Availability END) TOTAL_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN Weight ELSE 0 END), 0) TOTAL_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted') THEN KLIP_Availability END) TOTAL_ACCEPTED_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted') THEN Weight ELSE 0 END), 0) TOTAL_ACCEPTED_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Pending') THEN KLIP_Availability END) TOTAL_PENDING_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Pending') THEN Weight ELSE 0 END), 0) TOTAL_PENDING_CONFIRMED_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE Width > 1550
        
      UNION
        
      SELECT
        5 Sequence,
        'Coils without Oil' Alarms,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN KLIP_Availability END) TOTAL_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN Weight ELSE 0 END), 0) TOTAL_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted') THEN KLIP_Availability END) TOTAL_ACCEPTED_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted') THEN Weight ELSE 0 END), 0) TOTAL_ACCEPTED_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Pending') THEN KLIP_Availability END) TOTAL_PENDING_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Pending') THEN Weight ELSE 0 END), 0) TOTAL_PENDING_CONFIRMED_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE OilInProgram IS NULL
        
      UNION
        
      SELECT
        6 Sequence,
        'Coils with Oil 1' Alarms,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN KLIP_Availability END) TOTAL_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN Weight ELSE 0 END), 0) TOTAL_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted') THEN KLIP_Availability END) TOTAL_ACCEPTED_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted') THEN Weight ELSE 0 END), 0) TOTAL_ACCEPTED_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Pending') THEN KLIP_Availability END) TOTAL_PENDING_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Pending') THEN Weight ELSE 0 END), 0) TOTAL_PENDING_CONFIRMED_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE OilInProgram LIKE '1%'
        
      UNION
        
      SELECT
        7 Sequence,
        'Coils with Oil 2' Alarms,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN KLIP_Availability END) TOTAL_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN Weight ELSE 0 END), 0) TOTAL_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted') THEN KLIP_Availability END) TOTAL_ACCEPTED_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted') THEN Weight ELSE 0 END), 0) TOTAL_ACCEPTED_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Pending') THEN KLIP_Availability END) TOTAL_PENDING_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Pending') THEN Weight ELSE 0 END), 0) TOTAL_PENDING_CONFIRMED_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE OilInProgram LIKE '2%'
        
      UNION
        
      SELECT
        8 Sequence,
        'Coils with Planned EdgeTimming (CB)' Alarms,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN KLIP_Availability END) TOTAL_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN Weight ELSE 0 END), 0) TOTAL_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted') THEN KLIP_Availability END) TOTAL_ACCEPTED_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted') THEN Weight ELSE 0 END), 0) TOTAL_ACCEPTED_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Pending') THEN KLIP_Availability END) TOTAL_PENDING_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Pending') THEN Weight ELSE 0 END), 0) TOTAL_PENDING_CONFIRMED_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE PlannedEdgeTrimming = 'Y'
        
      UNION
        
      SELECT
        9 Sequence,
        'Coils with UnPlanned EdgeTimming (CBR)' Alarms,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN KLIP_Availability END) TOTAL_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted', 'Pending') THEN Weight ELSE 0 END), 0) TOTAL_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Accepted') THEN KLIP_Availability END) TOTAL_ACCEPTED_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Accepted') THEN Weight ELSE 0 END), 0) TOTAL_ACCEPTED_CONFIRMED_Tons,
        COUNT(CASE WHEN KLIP_Availability IN ('Pending') THEN KLIP_Availability END) TOTAL_PENDING_CONFIRMED_No_Coils,
        NVL(SUM(CASE WHEN KLIP_Availability IN ('Pending') THEN Weight ELSE 0 END), 0) TOTAL_PENDING_CONFIRMED_Tons
        FROM XSTOCKREVIEW_PL_VD WHERE UnPlannedEdgeTrimming = 'Y') 
	    
	ORDER BY Sequence
/


DECLARE
	vObjName dd_obj.objname%TYPE := 'XSTOCKREVIEW_ALARMS_PL_VD';
	vTables VARCHAR2 (200) := 'XSTOCKREVIEW_PL_VD';
 
BEGIN
	kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'ALARMS');
   
	kmpddgenonl.fillDDOnlTabs('XSTOCKREVIEW_ALARMS_PL_VD');
	COMMIT;
END;
/