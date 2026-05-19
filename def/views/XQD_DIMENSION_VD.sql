CREATE OR REPLACE FORCE VIEW XQD_DIMENSION_VD AS
SELECT
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XQD_DIMENSION_VD
--
-- DESCRIPTION: project specific view for QD dimension.
--
-- HISTORY:     zliu 2023-12-06 created
--              ds   2025-09-19 update  MESSE-1412
--              gs   2025-09-10 update  MESSE-1188                    
--
-- last update $Author: gokul.s $ $Date:: 2025-09-24 14:31:35 +0530 #$ $Revision: 27989 $  																			
--
-- ===========================================================================
  M.ME_ID
 ,M.DICKE                                                                                                -- Coil Actual thickness
 ,FF.OUTTHICKNESSTGT THICKNESS_NOM                                                                       -- Nominal thickness
 ,kmpQMDefectTestModPrx.getNValueposteplinecharFromMat(M.ME_ID, 'THICKNESS_ROLL_TGT') THICKNESS_ROLL_TGT -- Rolling target thickness  --MESSE-1188
 ,'['||HRF.OUTTHICKNESSMIN||','||HRF.OUTTHICKNESSMAX||']' HRTHICKNESS_TOL                                -- Thickness Tolerances
 ,'['||PF.OUTTHICKNESSMIN||','||PF.OUTTHICKNESSMAX||']' PKTHICKNESS_TOL                                  -- Thickness Tolerances                                  
 ,M.BREITE                                                                                               -- Real width
 ,FF.OUTWIDTHTGT   WIDTH_NOM                                                                             -- Nominal width
 ,'['||HRF.OUTWIDTHMIN||','||HRF.OUTWIDTHMAX||']' HRWIDTH_TOL                                            -- width Tolerances
 ,'['||PF.OUTWIDTHMIN||','||PF.OUTWIDTHMAX||']' PKWIDTH_TOL                                              -- width Tolerances
 ,M.INNENDM                                                                                              -- Inner diameter
 ,M.DIAGONALE                                                                                            -- External diameter
 ,kmpQMInspectionPesPrx.getILotValueNum(INSPECTIONLOT.INSPECTIONLOTID, 'DISTANCE_INSP')  DISTANCE_INSP   -- Distance at which the systematic is cut
 ,kmpQMInspectionPesPrx.getILotValueNum(INSPECTIONLOT.INSPECTIONLOTID, 'THICKNESS_INSP') THICKNESS_INSP  -- Thickness measured in systematic
 ,kmpQMInspectionPesPrx.getILotValueNum(INSPECTIONLOT.INSPECTIONLOTID, 'WIDTH_INSP') WIDTH_INSP          -- Width measured in systematic
 ,kmpQMInspectionPesPrx.getILotValueNum(INSPECTIONLOT.INSPECTIONLOTID, 'CROWN_LO') CROWN_LO              -- Arrow on operator side
 ,kmpQMInspectionPesPrx.getILotValueNum(INSPECTIONLOT.INSPECTIONLOTID, 'CROWN_LM') CROWN_LM              -- Arrow motor side
 --,M.BEMERKUNG REMARK_INSP                                                                              -- Systematic comments -- Removed : DS MESSE-1412
 ,SAMP_MAT.SAMPMATID                                                                            
 ,kmpQMDefectTestModPrx.getMatBemerkung(M.ME_ID) REMARK_INSP                                             -- Systematic comments -- Added : DS MESSE-1412
 ,kmpPAMPrx.getMVDataValue(M.ME_ID,'CROWN_OPERATOR') CROWN_OPERATOR                                        --Aut crown operator side --MESSE-1188
 ,kmpPAMPrx.getMVDataValue(M.ME_ID,'CROWN_DRIVE') CROWN_DRIVE                                              --Aut crown motor side    --MESSE-1188                                            
FROM MAT M
      LEFT JOIN  XMAT_QD QD ON M.ME_ID = QD.ME_ID 
      LEFT JOIN  FAU ON M.FA_NR = FAU.FA_NR
      LEFT JOIN  FAG FF ON FAU.MASTERPOID = FF.FA_NR AND FF.AG_ID = entERPPOStepPESPrj.getLastProductionStep (FAU.MASTERPOID)
      LEFT JOIN  FAG HRF ON FAU.MASTERPOID = HRF.FA_NR AND HRF.AGTYP = 'HR'
      LEFT JOIN  FAG PF ON FAU.MASTERPOID = PF.FA_NR AND PF.AGTYP = 'PL'
      LEFT JOIN  SAMP_MAT ON QD.INSP_SAMP_IDENT = SAMP_MAT.SAMP_IDENT
      LEFT JOIN  TESTINSTRUCTIONHEAD TIHEAD ON SAMP_MAT.SAMPMATID = TIHEAD.SAMPMATID AND TIHEAD.QMOPERATION = 'INSP' -- MESSE-1478
      LEFT JOIN  INSPECTIONLOT ON TIHEAD.TESTINSTRUCTIONID = INSPECTIONLOT.REFKEY AND NVL(INSPECTIONLOT.REFTYPE,'TEST') = 'TEST'

/
COMMENT ON TABLE XQD_DIMENSION_VD IS 'project specific view for QD dimension.';
/
--COMMENT ON COLUMN XQD_DIMENSION_VD.%column_name% IS '%column-description%'
COMMENT ON COLUMN "AMSESTP"."XQD_DIMENSION_VD"."THICKNESS_ROLL_TGT" IS 'XMAT_QD: PRJ: Rolling target thickness';
COMMENT ON COLUMN "AMSESTP"."XQD_DIMENSION_VD"."CROWN_OPERATOR" IS 'XMAT_QD: PRJ: Aut crown operator side';
COMMENT ON COLUMN "AMSESTP"."XQD_DIMENSION_VD"."CROWN_DRIVE" IS 'XMAT_QD: PRJ: Aut crown motor side';
--/
/
DECLARE
  vObjName DD_Obj.ObjName%TYPE := 'XQD_DIMENSION_VD' ;
  vTables  VARCHAR2(200):= 'MAT,XMAT_QD,FAU,FAG';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    --pi_entityName   => NULL,
    pi_tableComment => 'project specific view for QD dimension.',
    pi_DDSystem     => 'PRJ-GUI',
    pi_PKList       => 'ME_ID');
  COMMIT;
END;
/

-- final NOP command
BEGIN 

 UPDATE DD_ATTR SET DISPLAYLEN = 10 WHERE OBJNAME = 'XQD_DIMENSION_VD' AND ATTRNAME IN('THICKNESS_ROLL_TGT','CROWN_OPERATOR','CROWN_DRIVE');
 UPDATE DD_ATTR SET DATATYPE = 'NUMBER' WHERE OBJNAME = 'XQD_OTHERDATA_VD' AND ATTRNAME IN ('THICKNESS_ROLL_TGT','CROWN_OPERATOR','CROWN_DRIVE'); 

 UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = 'Rolling Target', DISPLAYNAMELONG = 'Rolling Target Thickness' WHERE OBJNAME = 'XQD_DIMENSION_VD' AND ATTRNAME = 'THICKNESS_ROLL_TGT';
 UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = 'Aut Crown Operator', DISPLAYNAMELONG = 'Aut Crown Operator Side' WHERE OBJNAME = 'XQD_DIMENSION_VD' AND ATTRNAME = 'CROWN_OPERATOR';
 UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = 'Aut Crown Motor', DISPLAYNAMELONG = 'Aut Crown Motor Side' WHERE OBJNAME = 'XQD_DIMENSION_VD' AND ATTRNAME = 'CROWN_DRIVE';
	

 UPDATE DDGUI_ATTR SET ISEDITABLE = 'Y' WHERE OBJNAME = 'XQD_DIMENSION_VD' AND ATTRNAME IN ('INNENDM');


	kmpddgenonl.fillDDOnlTabs('XQD_DIMENSION_VD');
COMMIT;

 END;
/
