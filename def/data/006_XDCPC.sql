-- =========================================================================
--              Copyright (C) 2019 PSI Metals
--
-- SCRIPT:      insertXDCPC.sql
--
-- DESCRIPTION: add master data to the table XDCPC (data from 2023/08/28)
--
-- last update $Author: sbarreras $ $Date: 2023-08-29 22:57:04 +0530 (Tue, 29 Aug 2023) $Revision:  $
--
-- HISTORY: sbarreras 2023-08-28 created   
--

DECLARE
PROCEDURE L_InsertIfNotExists ( pi_family   VARCHAR2
                              , pi_grade    NUMBER
                              , pi_quality  VARCHAR2
                              , pi_format   VARCHAR2
							  , pi_minwidth NUMBER
							  , pi_maxwidth NUMBER
							  , pi_minthick NUMBER
							  , pi_maxthick NUMBER							  
							  )
IS                            
BEGIN
  IF NOT tabXDCPC.exist(pi_family, pi_grade, pi_quality, pi_format, pi_minthick, pi_maxthick)
  THEN
    INSERT INTO XDCPC(FAMILY, GRADE, QUALITY, FORMAT, MINWIDTH, MAXWIDTH, MINTHICKNESS, MAXTHICKNESS)
    VALUES (pi_family, pi_grade, pi_quality, pi_format, pi_minwidth, pi_maxwidth, pi_minthick, pi_maxthick );
  END IF;
END L_InsertIfNotExists;

-- =========================================================================

BEGIN
  L_InsertIfNotExists ('High Mn',1001,'X120MN13', 'BC', 985, 1350, 3.0, 6.0);
  L_InsertIfNotExists ('High Mn',1021,'CRYOX55Mn22', 'BC', 985, 1350, 3.0, 6.0);
  L_InsertIfNotExists ('STR',2011,'LAGRIMADA', 'BC', 1000, 1550, 3.0, 12.7);
  L_InsertIfNotExists ('STR',2011,'LAGRI-S235JR+AR', 'BC', 1000, 1550, 3.0, 12.7);
  L_InsertIfNotExists ('DD',2011,'LAGRIMADA-DD11', 'BC', 1000, 1550, 3.0, 12.7);
  L_InsertIfNotExists ('DD',2011,'LAGRIMADD11CATA', 'BC', 1000, 1550, 3.0, 12.7);
  L_InsertIfNotExists ('DD',3101,'DD11', 'BC', 985, 1020, 1.0, 1.09);
  L_InsertIfNotExists ('DD',3101,'DD11', 'BC', 985, 1250, 1.1, 1.19);
  L_InsertIfNotExists ('DD',3101,'DD11', 'BC', 985, 1265, 1.2, 1.349);
  L_InsertIfNotExists ('DD',3101,'DD11', 'BC', 985, 1360, 1.35, 1.469);
  L_InsertIfNotExists ('DD',3101,'DD11', 'BC', 985, 1400, 1.47, 1.49);
  L_InsertIfNotExists ('DD',3101,'DD11', 'BC', 985, 1550, 1.5, 15.0);
  L_InsertIfNotExists ('DD',3101,'DD11', 'PC', 985, 1530, 1.0, 4.04);  
  L_InsertIfNotExists ('DD',3101,'DD11 AFCS', 'BC', 985, 1020, 1.0, 1.09);
  L_InsertIfNotExists ('DD',3101,'DD11 AFCS', 'BC', 985, 1250, 1.1, 1.19);
  L_InsertIfNotExists ('DD',3101,'DD11 AFCS', 'BC', 985, 1265, 1.2, 1.349);
  L_InsertIfNotExists ('DD',3101,'DD11 AFCS', 'BC', 985, 1360, 1.35, 1.469);
  L_InsertIfNotExists ('DD',3101,'DD11 AFCS', 'BC', 985, 1400, 1.47, 1.49);
  L_InsertIfNotExists ('DD',3101,'DD11 AFCS', 'BC', 985, 1550, 1.5, 15.0);
  L_InsertIfNotExists ('DD',3101,'DD11 AFCS', 'PC', 985, 1530, 1.0, 4.04); 
  L_InsertIfNotExists ('DD',3101,'DD11CL1', 'BC', 985, 1020, 1.0, 1.09);
  L_InsertIfNotExists ('DD',3101,'DD11CL1', 'BC', 985, 1250, 1.1, 1.19);
  L_InsertIfNotExists ('DD',3101,'DD11CL1', 'BC', 985, 1265, 1.2, 1.349);
  L_InsertIfNotExists ('DD',3101,'DD11CL1', 'BC', 985, 1360, 1.35, 1.469);
  L_InsertIfNotExists ('DD',3101,'DD11CL1', 'BC', 985, 1400, 1.47, 1.49);
  L_InsertIfNotExists ('DD',3101,'DD11CL1', 'BC', 985, 1550, 1.5, 15.0);
  L_InsertIfNotExists ('DD',3101,'DD11CL1', 'PC', 985, 1530, 1.0, 4.04); 
  L_InsertIfNotExists ('DD',3101,'DD11-CAT-A', 'BC', 985, 1020, 1.0, 1.09);
  L_InsertIfNotExists ('DD',3101,'DD11-CAT-A', 'BC', 985, 1250, 1.1, 1.19);
  L_InsertIfNotExists ('DD',3101,'DD11-CAT-A', 'BC', 985, 1265, 1.2, 1.349);
  L_InsertIfNotExists ('DD',3101,'DD11-CAT-A', 'BC', 985, 1360, 1.35, 1.469);
  L_InsertIfNotExists ('DD',3101,'DD11-CAT-A', 'BC', 985, 1400, 1.47, 1.49);
  L_InsertIfNotExists ('DD',3101,'DD11-CAT-A', 'BC', 985, 1550, 1.5, 15.0);
  L_InsertIfNotExists ('DD',3101,'DD11-CAT-A', 'PC', 985, 1530, 1.0, 4.04);  

  L_InsertIfNotExists ('DD',3101,'1C', 'BC', 985, 1020, 1.2, 1.29);
  L_InsertIfNotExists ('DD',3101,'1C', 'BC', 985, 1350, 1.3, 1.49);
  L_InsertIfNotExists ('DD',3101,'1C', 'BC', 985, 1500, 1.5, 1.79);
  L_InsertIfNotExists ('DD',3101,'1C', 'BC', 985, 1550, 1.8, 8.0);
  L_InsertIfNotExists ('DD',3101,'1C', 'PC', 985, 1530, 1.0, 4.04); 
  
  L_InsertIfNotExists ('DD',3101,'HC', 'BC', 985, 1020, 1.2, 1.29);
  L_InsertIfNotExists ('DD',3101,'HC', 'BC', 985, 1350, 1.3, 1.49);
  L_InsertIfNotExists ('DD',3101,'HC', 'BC', 985, 1500, 1.5, 1.79);
  L_InsertIfNotExists ('DD',3101,'HC', 'BC', 985, 1550, 1.8, 12.7);
  L_InsertIfNotExists ('DD',3101,'HC', 'PC', 985, 1530, 1.0, 4.04); 
  
  L_InsertIfNotExists ('STR',3101,'S185+AR', 'BC', 985, 1020, 1.2, 1.29);
  L_InsertIfNotExists ('STR',3101,'S185+AR', 'BC', 985, 1350, 1.3, 1.49);
  L_InsertIfNotExists ('STR',3101,'S185+AR', 'BC', 985, 1500, 1.5, 1.79);
  L_InsertIfNotExists ('STR',3101,'S185+AR', 'BC', 985, 1550, 1.8, 12.7);
  L_InsertIfNotExists ('STR',3101,'S185+AR', 'PC', 985, 1530, 1.0, 4.04); 

  L_InsertIfNotExists ('DD',3101,'S185+AR-CAT_A', 'BC', 985, 1020, 1.2, 1.29);
  L_InsertIfNotExists ('DD',3101,'S185+AR-CAT_A', 'BC', 985, 1350, 1.3, 1.49);
  L_InsertIfNotExists ('DD',3101,'S185+AR-CAT_A', 'BC', 985, 1500, 1.5, 1.79);
  L_InsertIfNotExists ('DD',3101,'S185+AR-CAT_A', 'BC', 985, 1550, 1.8, 12.7);
  L_InsertIfNotExists ('DD',3101,'S185+AR-CAT_A', 'PC', 985, 1530, 1.0, 4.04);   
  
  COMMIT;
    
END;
/