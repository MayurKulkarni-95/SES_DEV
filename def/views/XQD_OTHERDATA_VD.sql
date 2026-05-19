CREATE OR REPLACE FORCE VIEW XQD_OTHERDATA_VD AS
SELECT
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- VIEW:        XQD_OTHERDATA_VD
--
-- DESCRIPTION: Project specific view to show general information from MAT, ORDER,
--              Production journal and so on, some data could be modified directly 
--              in the GUI.
--
-- HISTORY:     zliu 2023-12-06 created
--              gs   2025-09-10 update  MESSE-1188
--              gs   2025-10-06 update  MESSE-1188
--              gs   2025-10-13 update  MESSE-884 
--              vp   2025-10-15, Need to change TP_XXX parameters for CP_XXX
--              gs   2025-10-24 update  MESSE-884 add new subquery for PROG_PICKLED_NUMBER
--              
-- last update $Author: gokul.s $ $Date:: 2025-11-04 10:02:18 +0530 #$ $Revision: 29879 $
--
-- ===========================================================================
  M.ME_ID
 ,M.BEZEICHNUNG                           -- Identification number of the coil 
 ,M.HEATNO                                -- Identification number of the Heat
 ,entMatPrx.getProductionDate(M.ME_ID)  DISCHARGED_DATE    -- Date that the coil was produced
 ,kmpQMDefectTestModPrx.getDischargedTeam(M.ME_ID)  DISCHARGED_SHIFT   -- Relay that discharges the bobbin
 ,kmpQMDefectTestModPrx.getShiftDuration(M.ME_ID) SCHEDULE_SHIFT       -- Schedule of that relay/
 ,SUBSTR(NVL(MOTH.ME_ID , M.ME_ID), 1, LENGTH(NVL(MOTH.ME_ID , M.ME_ID)) - 1) PLANNED_COIL_ID                    -- Planned coil
 ,M.XSLABID                            -- Slab number (Skip this one, there will be a new column in MAT)
 ,NVL(HEAT.GRADECHEMISTRY, M.GRADE) CAST_STEELGRADE              -- Steel grade of that casting
 ,kmpCharAuxPrx.getPoCharCValue((SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'HR_FA_NR' AND MATCHAR.ME_ID = M.ME_ID),'DEV_STATUS') DEVELOPING_GRADE_FLAG --Development stage in case of developing grade
 ,LAGER.LOCATIONDISPTEXT LOCATIONID                       -- Location of the coil
 ,DECODE(M.XAPADATE,NULL,'N','Y') APA_FLAG                           -- If the coil is in APA
 ,(SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'HR_ORDERID' AND MATCHAR.ME_ID = M.ME_ID) ORDER_PLANNED                    -- Planned internal order (To Be Discussed)
 ,LTRIM((SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'HR_ORDERITEMID' AND MATCHAR.ME_ID = M.ME_ID), '0') ORDER_PLANNED_POS              -- Planned internal order position
 ,kmpFAUPrx.getSalesOrderNumber(FAU.MASTERPOID) REAL_ORDER                       -- Current internal order (To Be Discussed)
 ,LTRIM(kmpFAUPrx.getSalesOrderItemNumber(FAU.MASTERPOID), '0') REAL_ORDER_POS              -- Position of the current internal order.
 ,kmpQMDefectTestModPrx.getPlannedSOI(M.ME_ID) PLANNED_SOI --planned SAP order  
 ,kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'CODPDSAP') SAP_ORDER           -- SAP Order 
 ,kmpQMDefectTestModPrx.getInquiryNumber(M.ME_ID) INQUIRY_ORDER                   -- Inquiry Number
 ,(SELECT NVL(kmpCharAuxPrx.getPoCharCValue((SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'HR_FA_NR' AND MATCHAR.ME_ID = M.ME_ID),'CP_STGRNAME'),   --MESSE-811
              kmpCharAuxPrx.getPoCharCValue((SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'HR_FA_NR' AND MATCHAR.ME_ID = M.ME_ID),'TP_STGRNAME'))
    FROM DUAL) AS INIT_QUALITY     -- Initial quality
 ,entMatPrx.getQuality(M.ME_ID) FINAL_QUALITY                      -- Final quality
 ,kmpCharAuxPrx.getPoCharCValue((SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'HR_FA_NR' AND MATCHAR.ME_ID = M.ME_ID),'CLASE_CALIDAD') INIT_QUALITY_CLASS -- Initial quality class             
 ,M.XCALIDAD FINAL_QUALITY_CLASS                -- Final quality class (To Be Discussed)
 ,M.XPROCESSWEIGHT                        -- Weight Level 2
 ,M.XCOMMERCIALWEIGHT                     -- Commercial weight
 ,CASE WHEN M.DEFECTINFO LIKE '%4354%' OR M.XCOMMERCIALWEIGHT IS NULL
  THEN 'N'
  ELSE 'Y' END  VALIDATEDWEIGHT     -- Validated weight
 ,NVL(kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'CP_USE'), kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'TP_USE')) FINAL_USE -- Final use          --MESSE-811             
 ,NVL(kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'CP_USE_DENOMINACION'),       -- MESSE-811
      kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'TP_USE_DENOMINACION'))  FINAL_USE_COMMENT                   -- Final use comments (To Be Disccussed)
 ,'ZA_PRD_CLI_USE' FINAL_USE_DOMAIN
 ,kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'ENDUS') END_CUSTOMER -- End customer         
 ,kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'SOLDTO') SOLD_TO -- End customer            
 ,kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'SHIPTO') SHIP_TO -- End customer   
 ,kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'SFCCP') SFCCP  -- SFC + C          
 ,entMatPrx.getInvoicedStatus(M.ME_ID) INVOICED_FLAG         -- Invoiced or not (To Be Discussed)
 ,(SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'SURFACE_ASPECT' AND MATCHAR.ME_ID = M.ME_ID) SURFACE_ASPECT   -- Surface aspect of the coil 
 ,kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'SURFACE_ASPECT') ORDER_SURFACE_ASPECT --(Change the release from POOPCHAR to POCHAR) Surface aspect of the order              
 ,kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'CASCARILLA_ADHERENTE') ADHESIVE_SCALE                     -- Adhesive scale (To Be Discussed)
 ,CASE NVL(kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'CP_EDGETRIMMEDINLASTTOOLCD'), 
           kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID,'TP_EDGETRIMMEDINLASTTOOLCD'))
    WHEN 'IMP' THEN 'S'
    WHEN NULL THEN NULL
    ELSE 'N' END  SHEARED_EDGE                       -- Sheared edges 
 ,(SELECT NVALUE FROM MATCHAR WHERE CHARNAME = 'COILER_NR' AND MATCHAR.ME_ID = M.ME_ID) DOWNCOILER                         -- Downcoiler (To Be Discussed)
 ,kmpQMDefectTestModPrx.getPgNameFromMat(M.ME_ID)  PICKLING_PG                    -- Pickling program get PG_NAME FROM PG  --MESSE-884
 ,kmpQMDefectTestModPrx.getRPGNameFromMat(M.ME_ID)  REPAIR_PG                     -- Reairing program get PG_NAME FROM PG  --MESSE-884
 ,kmpQMDefectTestModPrx.getPicklingLineFromMat(M.ME_ID) PICKLING_LINE             -- Pickling line
 ,M.ME_ID PICKLING_LINE_ME_ID                                                     -- Dummy for pickling line                 
 ,kmpQMDefectTestModPrx.getProgPickeldNOFromPgz (M.ME_ID) PROG_PICKLED_NO         -- PICKLED_NUMBER                         --MESSE-884   
 ,kmpQMDefectTestModPrx.getProgRepaiedNOFromPgz (M.ME_ID) PROG_REPAIRED_NO        -- REPAIRED_NUMBER                        --MESSE-884
 ,kmpCharAuxPrx.getPoCharCValue((SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'HR_FA_NR' AND MATCHAR.ME_ID = M.ME_ID),'XCARB_TYPE') ORDERXCARB -- Order type depending if it is XCARB           
 ,entMatPrx.getCoilXcarb(M.ME_ID) COILXCARB
 ,(SELECT NVALUE FROM MATCHAR WHERE CHARNAME = 'TOTEMCO2' AND MATCHAR.ME_ID = M.ME_ID) TOTEMCO2                           -- Kgs of CO2 per Tn data coming from level 2
 ,(SELECT NVALUE FROM MATCHAR WHERE CHARNAME = 'SCRAP_PERCENTAGE' AND MATCHAR.ME_ID = M.ME_ID) SCRAP_PERCENTAGE           -- Percentage of scrap used in the scrap mix of that casting
 ,(SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'CLAIM_NO' AND MATCHAR.ME_ID = M.ME_ID) CLAIM_NO                           -- Claim number
 ,(SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'REASON4CLAIM' AND MATCHAR.ME_ID = M.ME_ID) REASON4CLAIM                       -- Claim reason
 ,'DEVMGMT_REASONS' AS ACTIONCODEGROUP_CLAIM        -- QM action code group for selection
 ,'CLAIM_REASONS' AS ACTIONCODESET_CLAIM            -- QM action code set of claim for selection
 ,kmpQMQDPrx.flag4downgrade(M.ME_ID) FLAG4DOWNGRADE
 ,M.KZRUECKLIEFERUNG
 ,NVL(entMatPrx.getOilingCodeDesc(M.ME_ID), entMatPrx.getOilingCode(M.ME_ID))  OILING_CODE          
 ,NVL(NVL((SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'CP_PACKCD' AND MATCHAR.ME_ID = M.ME_ID),   --MESSE-811
           kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID, 'CP_PACKCD') ),
            NVL ((SELECT CVALUE FROM MATCHAR WHERE CHARNAME = 'TP_PACKCD' AND MATCHAR.ME_ID = M.ME_ID),
                  kmpQMDefectTestModPrx.getPOCharFromMat(M.ME_ID, 'TP_PACKCD') )) PACKING_CODE
 ,entMatPrx.isDeallocated(M.ME_ID) FLAGEDITABLEFIELDS
 ,'['||kmpQMDefectTestModPrx.getNValuePOCharFromMat(M.ME_ID,'CP_WIDTOLMINUS')||','||kmpQMDefectTestModPrx.getNValuePOCharFromMat(M.ME_ID,'CP_WIDTOLPLUS') ||']'  CP_WIDTH_TOL    --Width Tolerance Minus,Plus           --MESSE-1188
FROM MAT M, MAT HEAT, MAT MOTH, LAGER, FAU
WHERE M.HEATNO  = HEAT.BEZEICHNUNG(+)
  AND M.XHRCOILID = MOTH.BEZEICHNUNG(+)
  AND M.ME_ID   = LAGER.ME_ID(+)
  AND M.FA_NR = FAU.FA_NR(+) 
  AND M.TYP = 'RG'
/
COMMENT ON TABLE XQD_OTHERDATA_VD IS 'Project specific view to show general information from MAT, ORDER, Production journal and so on.';
/
COMMENT ON COLUMN "AMSESTP"."XQD_OTHERDATA_VD"."CP_WIDTH_TOL" IS 'MAT: Width Tolerance Minus,Plus';																															 
--/
/
DECLARE
  vObjName DD_Obj.ObjName%TYPE := 'XQD_OTHERDATA_VD' ;
  vTables  VARCHAR2(200):= 'MAT,FAU,FAG,PRODUCTIONJOURNAL,LAGER,POCHAR';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    --pi_entityName   => NULL,
    pi_tableComment => 'show general information from MAT, ORDER, Production journal.',
    pi_DDSystem     => 'PRJ-GUI',
    pi_PKList       => 'ME_ID');
  COMMIT;
END;
/
/
-- final NOP command
BEGIN 
 
 /* UPDATE DD_ATTR SET RELATIONKIND = 'TO_ONE', RELATIONOBJNAME = 'XPACKINGCODE_VD', DISPLAYFORMAT = 'fmtEdit=bvContentAssist' WHERE OBJNAME = 'XQD_OTHERDATA_VD' AND ATTRNAME = 'CP_WIDTOLMINUS';
   UPDATE DD_ATTR SET RELATIONKIND = 'TO_ONE', RELATIONOBJNAME = 'XPACKINGCODE_VD', DISPLAYFORMAT = 'fmtEdit=bvContentAssist' WHERE OBJNAME = 'XQD_OTHERDATA_VD' AND ATTRNAME = 'CP_WIDTOLMINUS';
  */																																							  
/*										 
  UPDATE DD_ATTR SET RELATIONOBJNAME = NULL 
  ,DATATYPE = 'VARCHAR2'
  ,RELATIONKIND = NULL
  ,DISPLAYFORMAT=NULL
  ,DISPLAYLEN = 10
  ,DATALENABS=83
  WHERE OBJNAME = 'XQD_OTHERDATA_VD' AND ATTRNAME IN('CP_WIDTH_TOL'); 
  
  UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = 'CP Width Tol', DISPLAYNAMELONG = 'CP Width Tolerance' WHERE OBJNAME = 'XQD_OTHERDATA_VD' AND ATTRNAME = 'CP_WIDTH_TOL';
	
  UPDATE DDGUI_ATTR SET ISEDITABLE = 'N' WHERE OBJNAME = 'XQD_OTHERDATA_VD' AND ATTRNAME IN ('SCRAP_PERCENTAGE');
*/
 UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = 'Pickling program', DISPLAYNAMELONG = 'Pickling program' WHERE OBJNAME = 'XQD_OTHERDATA_VD' AND ATTRNAME = 'PICKLING_PG'; --MESSE-884
  kmpddgenonl.fillDDOnlTabs('XQD_OTHERDATA_VD');
UPDATE DD_ATTRTEXT SET DISPLAYNAMESHORT = 'Repaired Coil Planned', DISPLAYNAMELONG = 'Repaired Coil Planned' WHERE OBJNAME = 'XQD_OTHERDATA_VD' AND ATTRNAME = 'PROG_REPAIRED_NO'; --MESSE-884
  kmpddgenonl.fillDDOnlTabs('XQD_OTHERDATA_VD');
COMMIT;
END;
/
-- all of the PO CHAR use FAU.MASTERPO to decide if it's a rework order or production order
