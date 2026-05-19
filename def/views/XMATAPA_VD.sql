--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XMATAPA_VD
--
-- DESCRIPTION: View to to store if the material is in APA
--
-- HISTORY:     mah      created 2023-06-02
--
-- (PRJ) last update $Author: RS $ $Date:: 2023-06-02 13:18:26 +0000 #$ $Revision: 7579 $
--
-- =========================================================================

CREATE OR REPLACE FORCE VIEW XMATAPA_VD
AS
	SELECT 
	  MAT.BEZEICHNUNG,
	  MAT.ME_ID, 
	  MAT.XAPADATE, 
	  CASE WHEN XAPADATE IS NULL THEN 'N' ELSE 'Y' END ISSELECTED
	FROM MAT 
    		
/

DECLARE
	vObjName dd_obj.objname%TYPE := 'XMATAPA_VD';
	vTables VARCHAR2 (200) := 'MAT';
 
BEGIN
	kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'ME_ID');

	kmpddgenonl.fillDDOnlTabs('XMATAPA_VD');
	COMMIT;

	glogen.genPackV2Db (
    pi_ViewName      =>  'XMATAPA_VD',
    pi_TableNames   =>  'MAT',
    pi_ProcName     => null
    );
END;
/
	
