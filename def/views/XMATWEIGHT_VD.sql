--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XMATWEIGHT_VD
--
-- DESCRIPTION: View to to store process and commercial weight
--
-- HISTORY:     mah      created 2023-06-07
--
-- (PRJ) last update $Author: mahmed $ $Date:: 2023-06-12 18:48:35 +0530 #$ $Revision: 170 $
--
-- =========================================================================

CREATE OR REPLACE FORCE VIEW XMATWEIGHT_VD
AS
	SELECT 
	  MAT.BEZEICHNUNG,
	  MAT.GEW,
	  MAT.ME_ID, 
	  MAT.XPROCESSWEIGHT,
	  MAT.XCOMMERCIALWEIGHT,
	  NULL PROCESSWEIGHTSELECTED,
	  NULL COMMERCIALWEIGHTSELECTED	
	  FROM MAT;	
/

DECLARE
	vObjName dd_obj.objname%TYPE := 'XMATWEIGHT_VD';
	vTables VARCHAR2 (200) := 'MAT';
 
BEGIN
	kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'ME_ID');

	kmpddgenonl.fillDDOnlTabs('XMATWEIGHT_VD');
	COMMIT;

	glogen.genPackV2Db (
    pi_ViewName      =>  'XMATWEIGHT_VD',
    pi_TableNames   =>  'MAT',
    pi_ProcName     => null
    );
END;
/
	
