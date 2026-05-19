CREATE OR REPLACE FORCE EDITIONABLE VIEW "AMSESTP"."XREPAIRING_PLACE_VD" ("ANLAGE","BESCHREIBUNG") AS 
 SELECT ANLAGE, BESCHREIBUNG FROM LINE_MDL_VD
WHERE ANLAGENART IN ('REP', 'WAREHOUSE', 'PL')
ORDER BY BESCHREIBUNG;

   COMMENT ON COLUMN "AMSESTP"."XREPAIRING_PLACE_VD"."ANLAGE" IS 'ANLAGE: physical line (aggregate) of a line type (group of aggregates), e.g. SGA1 in correlation to aggregate group SGA. Using APS this entry has to correlate with SGA.';
   COMMENT ON COLUMN "AMSESTP"."XREPAIRING_PLACE_VD"."BESCHREIBUNG" IS 'ANLAGE: free text';



BEGIN
 kmpDDToolsPrj.postViewCreation(
 pi_ViewName     => 'XREPAIRING_PLACE_VD',
 pi_tabNameList  => 'ANLAGE',
 pi_ddsystem     => 'PRJ-GUI',
 pi_PKList       => 'ANLAGE');
 kmpddgenonl.fillDDOnlTabs('XREPAIRING_PLACE_VD');
 COMMIT;
END;