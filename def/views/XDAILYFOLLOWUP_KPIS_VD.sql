CREATE OR REPLACE FORCE EDITIONABLE VIEW "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" ("KPI_NAME", "DEFECTCLASS", "DEFECTTYPE", "DEFECTCLASS_PRIORITY", "IS_ACTIVE", "IS_HRC", "IS_PICKLED", "SUBITEMS", "CALCULATION_ORDER", "HAS_GRAPH", "REPORT_SECTION", "REPORT_POS", "REPORT_LABEL", "TXT_POS", "TXT_LABEL", "TARGET_PERCENTAGE", "TARGET_PERCENTAGE_NEW_PRODUCT") AS
WITH
-- ===========================================================================
--
-- Copyright (C) 2024 PSI Metals
--
-- VIEW:        XDAILYFOLLOWUP_KPIS_VD
--
-- DESCRIPTION: Project specific view for the configuration of the KPIs of the 
-- Daily Follow Up report.
--
-- HISTORY:     aperez 2024-04-03 created
--              atul.kashyap 2025-08-28 added column(DEFECTTYPE) to show defects associated to the corresponding Defect class
--              
-- last update $Author: atul.kashyap $ $Date:: 2025-08-28 17:36:36 +0530 #$ $Revision: 26480 $
--
-- ===========================================================================
KPIS_CTE AS (
    SELECT vc.DEFECTCLASS, LISTAGG(vc.DEFECTTYPE, '-') WITHIN GROUP (ORDER BY vc.DEFECTTYPE) AS DEFECTTYPE 
    FROM VLFEHLERTYP2CLASS vc
    GROUP BY vc.DEFECTCLASS
)
SELECT k.KPI_NAME,
 k.DEFECTCLASS,
 KPIS_CTE.DEFECTTYPE,
 k.DEFECTCLASS_PRIORITY,
 k.IS_ACTIVE,
 k.IS_HRC,
 k.IS_PICKLED,
 k.SUBITEMS,
 k.CALCULATION_ORDER,
 k.HAS_GRAPH,
 k.REPORT_SECTION,
 k.REPORT_POS,
 k.REPORT_LABEL,
 k.TXT_POS,
 k.TXT_LABEL,
 k.TARGET_PERCENTAGE,
k.TARGET_PERCENTAGE_NEW_PRODUCT
FROM 
  XDAILYFOLLOWUP_KPIS k LEFT OUTER JOIN KPIS_CTE
  ON k.DEFECTCLASS = KPIS_CTE.DEFECTCLASS
ORDER BY REPORT_POS;
/
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."KPI_NAME" IS 'XDAILYFOLLOWUP_KPIS: PRJ: Name of the KPI of the Daily Follow Up report';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."DEFECTCLASS" IS 'XDAILYFOLLOWUP_KPIS: PRJ: defect class that the current KPI is associated to.';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."DEFECTTYPE" IS 'show defects associated to the corresponding Defect class seperated by dash';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."DEFECTCLASS_PRIORITY" IS 'XDAILYFOLLOWUP_KPIS: PRJ: priority of the defect class when a MAT waiting for Quality Decision has defects belonging to different defect classes';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."IS_ACTIVE" IS 'XDAILYFOLLOWUP_KPIS: PRJ: flag that indicates whether the current KPI is active or not (to be calculated and shown in the report or not)';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."IS_HRC" IS 'XDAILYFOLLOWUP_KPIS: PRJ: flag that indicates whether the current KPI refers to Hot Rolled Coil material. Used for percentage and totals calculation.';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."IS_PICKLED" IS 'XDAILYFOLLOWUP_KPIS: PRJ: flag that indicates whether the current KPI refers to pickled material. Used for percentage and totals calculation.';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."SUBITEMS" IS 'XDAILYFOLLOWUP_KPIS: PRJ: semi-colon separated list that indicates what KPIs to add to obtain the current KPI';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."CALCULATION_ORDER" IS 'XDAILYFOLLOWUP_KPIS: PRJ: priority when calculating the KPIs (only applies for totals for now).';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."HAS_GRAPH" IS 'XDAILYFOLLOWUP_KPIS: PRJ: flag that indicates whether this KPI will be plotted in the graphs screens or not.';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."REPORT_SECTION" IS 'XDAILYFOLLOWUP_KPIS: PRJ: section of the report that the current KPI belongs to.';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."REPORT_POS" IS 'XDAILYFOLLOWUP_KPIS: PRJ: numeric position that the current KPI takes when shown in the Daily Follow Up report.';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."REPORT_LABEL" IS 'XDAILYFOLLOWUP_KPIS: PRJ: label for the current KPI in the Daily Follow Up report.';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."TXT_POS" IS 'XDAILYFOLLOWUP_KPIS: PRJ: numeric position that the current KPI takes when generating the Daily Follow Up TXT files.';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."TXT_LABEL" IS 'XDAILYFOLLOWUP_KPIS: PRJ: label for the current KPI in the Daily Follow Up TXT files.';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."TARGET_PERCENTAGE" IS 'XDAILYFOLLOWUP_KPIS: PRJ: target % value of the KPI, expressed in base 1 (1 = 100%, -0.544 = -54.4% and so on).';
COMMENT ON COLUMN "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD"."TARGET_PERCENTAGE_NEW_PRODUCT" IS 'XDAILYFOLLOWUP_KPIS: PRJ: target % value of the KPI, only new product, expressed in base 1 (1 = 100%, -0.544 = -54.4% and so on)..';
/

GRANT MERGE VIEW ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT FLASHBACK ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT DEBUG ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT QUERY REWRITE ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT ON COMMIT REFRESH ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT READ ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT UPDATE ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT SELECT ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT INSERT ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT DELETE ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RW";
GRANT READ ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RO";
GRANT SELECT ON "AMSESTP"."XDAILYFOLLOWUP_KPIS_VD" TO "R_AMSESTP_RO";
/
  
DECLARE
  vObjName DD_Obj.ObjName%TYPE := 'XDAILYFOLLOWUP_KPIS_VD' ;
  vTables  VARCHAR2(200):= 'XDAILYFOLLOWUP_KPIS';
BEGIN
  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    --pi_entityName   => vObjName,
    pi_tableComment => 'Project specific view for the configuration of the KPIs of the Daily Follow Up report.',
    pi_DDSystem     => 'PRJ-GUI',
    pi_PKList       => 'KPI_NAME');
  COMMIT;
END;
/

-- final NOP command
BEGIN NULL; END;
/