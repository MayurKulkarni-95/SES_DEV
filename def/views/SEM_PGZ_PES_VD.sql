CREATE OR REPLACE FORCE VIEW SEM_PGZ_PES_VD AS
SELECT
-- =========================================================================
--
-- Copyright (C) 2018 PSI Metals
--
-- VIEW:        SEM_PGZ_PES_VD
--
-- DESCRIPTION: Extends SEM_PGZ_VD with PES specific columns
--
-- HISTORY:     croth 22.03.2018 created
--
-- (PRJ) last update $Author: rsalt $ $Date:: 2023-08-15 21:47:01 +0530 #$ $Revision: 699 $
-- (STD) last update #Author: SGrob # #Date:: 2020-09-21 14:11:29 +0200 ## #Revision: 176264 #
--
-- =========================================================================
  pgz.*, 
    (SELECT COUNT(*)
    FROM Samp_Mat
    Where Samp_Mat.Reftype = 'MAT'
          AND SAMP_MAT.REFKEY= PGZ.ME_ID
          AND SAMP_MAT.SYS_KZ = 'A'
          AND SAMP_MAT.INSTRTYPE = 'SAMPLE'
          AND SAMP_MAT.SAMP_FLAG <> 'V' -- omit virtual samples
    ) SAMPLECNT,
    (SELECT COUNT(*)
    FROM INSPECTIONLOT, QMTESTLOT
    Where PGZ.ME_ID = QMTESTLOT.MATID
          AND QMTESTLOT.MATREFTYPE = 'MAT'
          AND INSPECTIONLOT.INSPECTIONLOTID = QMTESTLOT.INSPECTIONLOTID
          AND INSPECTIONLOT.SYS_KZ = 'A'
          AND INSPECTIONLOT.INSPECLOTTYPE IN ('TEST', 'QD')
    ) INSPECTLOGCNT
from SEM_PGZ_VD PGZ
/

COMMENT ON TABLE SEM_PGZ_PES_VD  IS 'Extends SEM_PGZ_VD with PES specific columns'
/

COMMENT ON COLUMN SEM_PGZ_PES_VD.SAMPLECNT IS
'Number of samples for this material ## Anzahl der Proben für dieses Material'
/
COMMENT ON COLUMN SEM_PGZ_PES_VD.INSPECTLOGCNT IS
'Number of inspection lots for this material ## Anzahl der Prüfpunkte für dieses Material'
/

DECLARE
vObjName dd_obj.objname%type:= 'SEM_PGZ_PES_VD' ;
vTables varchar2(200):= 'SEM_PGZ_VD';

BEGIN
  gloGen.GenViewComments(vObjName, vTables);

  kmpDDToolsPrj.postViewCreation(
    pi_ViewName     => vObjName,
    pi_tabNameList  => vTables,
    pi_ddsystem     => 'PES-S-GUI',
    pi_PKList       => 'PG_ID,LFD_ZEILE,LFD_ZEILE_SUB' );
  COMMIT;
END;
/
UPDATE DD_OBJ /* 7326831117 PK: "OBJNAME" -> "SEM_PGZ_VD_SOLID1TO1" */
SET OBJNAMEREF = 'SEM_PGZ_PES_VD', TBLNAME = 'SEM_PGZ_PES_VD'
WHERE OBJNAME = 'SEM_PGZ_VD_SOLID1TO1' /* AND OBJNAMEREF = 'SEM_PGZ_VD' AND TBLNAME = 'SEM_PGZ_VD' */;
UPDATE DD_OBJ /* 1921887840 PK: "OBJNAME" -> "SEM_PGZ_VD_SOLIDENDLESS" */
SET OBJNAMEREF = 'SEM_PGZ_PES_VD', TBLNAME = 'SEM_PGZ_PES_VD'
WHERE OBJNAME = 'SEM_PGZ_VD_SOLIDENDLESS' /* AND OBJNAMEREF = 'SEM_PGZ_VD' AND TBLNAME = 'SEM_PGZ_VD' */;
UPDATE DD_OBJ /* 1004538511 PK: "OBJNAME" -> "SEM_PGZ_VD_SOLIDMTON" */
SET OBJNAMEREF = 'SEM_PGZ_PES_VD', TBLNAME = 'SEM_PGZ_PES_VD'
WHERE OBJNAME = 'SEM_PGZ_VD_SOLIDMTON' /* AND OBJNAMEREF = 'SEM_PGZ_VD' AND TBLNAME = 'SEM_PGZ_VD' */;
COMMIT;
/
BEGIN NULL; END;
/



