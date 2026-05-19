--- =========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XPICKLING_WORKPLAN_OLD_VD
--
-- DESCRIPTION: View to store Pickling Workplan historical data
--
-- HISTORY:     msarkar      created 2025-03-28
--
-- (PRJ) last update $Author: msarkar $ $Date:: 2025-07-18 16:38:27 +0530 #$ $Revision: 24712 $
--
-- =========================================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW XPICKLING_WORKPLAN_OLD_VD
AS
	SELECT 
	  PRODUCTION_DATE,
	  MESSAGE
	  FROM XWORKPLAN
/
--DELETE FROM DD_OBJ WHERE OBJNAME = 'XPICKLING_WORKPLAN_OLD_VD';
-- BEGIN
-- 	kmpddgenonl.fillDDOnlTabs('XPICKLING_WORKPLAN_OLD_VD');
-- 	COMMIT;
-- END;
-- /
DECLARE
	vObjName dd_obj.objname%TYPE := 'XPICKLING_WORKPLAN_OLD_VD';
	vTables VARCHAR2 (200) := 'XWORKPLAN';
 
BEGIN
	kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PRJ-GUI',
    pi_PKList       => 'PRODUCTION_DATE');
    
	UPDATE DD_ATTR SET DATATYPE = 'DATE', DATALENABS = NULL, DATALENNUM = NULL, DISPLAYLEN = NULL, DISPLAYFORMATKIND = 'DATE', DISPLAYFORMAT = 'fmtDisplay=dtShort fmtEdit=dtShort' WHERE OBJNAME = 'XPICKLING_WORKPLAN_OLD_VD' AND ATTRNAME = 'PRODUCTION_DATE';
	UPDATE DD_ATTR SET DISPLAYLEN = 50 WHERE OBJNAME = 'XPICKLING_WORKPLAN_OLD_VD' AND ATTRNAME = 'MESSAGE';
  UPDATE DDGUI_ATTR SET ISEDITABLE = 'Y', DISPLAYROWSNO = 5 WHERE OBJNAME = 'XPICKLING_WORKPLAN_OLD_VD' AND ATTRNAME = 'MESSAGE';
	kmpddgenonl.fillDDOnlTabs('XPICKLING_WORKPLAN_OLD_VD');
	COMMIT;
END;
/