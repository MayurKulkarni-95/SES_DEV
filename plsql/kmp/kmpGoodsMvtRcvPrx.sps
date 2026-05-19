CREATE OR REPLACE PACKAGE kmpGoodsMvtRcvPrx AS
-- =========================================================================
--              Copyright (C) 2015 PSI Metals
--
-- PACKAGE:     kmpGoodsMvtRcvPrx
--
-- DESCRIPTION: package to handle business functionality
--              to telegram GoodsMvtRcv received from SAP
--
-- HISTORY:     PESPLSQL 2015-01-26 pre-generated
--              wf 2015-01-26  coded
--
-- last update $Author: apatra $ $Date:: 2023-10-24 18:13:53 +0530 #$ $Revision: 1282 $
--
-- =========================================================================


-- Global constants
-- -----------------
SIBBSYSTEM   CONSTANT DDSAP_SIBBDEF.DDSYSTEM%TYPE := 'SAP';

-- Procedures overview
-- -------------------
--  PROCEDURE bookLocationChangeRcv
--  PROCEDURE bookSOAssignRcv
--  PROCEDURE CoilReturnRcv
--  PROCEDURE PrintRequestRcv
--  PROCEDURE StockOwnerChgRcv
--  PROCEDURE CoilLoadStatusRcv
--  PROCEDURE CoilShipmentRcv

-- =========================================================================
--
-- PROCEDURE:    bookLocationChangeRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               LocationChangeRcv
--
-- HISTORY:      apatra 2023-10-24 created this procedure
--               procedure copied from standard bookGoodsMvtRcv
--
-- @param pi_tMAT         array of MAT structures (SAPSTD expects single Mat inside)
-- @param pi_tERP_GMData  array of ERP_GMDATA structures (SAPSTD expects single structure inside)
-- @param pi_tERPCHAR     array of characteristics if available
-- @param pio_EC          ERP_CONTROL entry as context
--
-- @throws       multiple from called functionality
--
-- =========================================================================
PROCEDURE bookLocationChangeRcv(
  pi_tMAT                       IN     tabMAT.typTabRow
 ,pi_tERP_GMDATA                IN     tabERP_GMDATA.typTabRow
 ,pi_tERPCHAR                   IN     kmpERPDefPrj.typTabERPCHAR
 ,pio_EC                        IN OUT ERP_CONTROL%ROWTYPE
);

-- =========================================================================
--
-- PROCEDURE:    bookSOAssignRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               SOAssignRcv
--
-- HISTORY:      apatra 2023-10-24 created this procedure
--               procedure copied from standard bookGoodsMvtRcv
--
-- @param pi_tMAT         array of MAT structures (SAPSTD expects single Mat inside)
-- @param pi_tERP_GMData  array of ERP_GMDATA structures (SAPSTD expects single structure inside)
-- @param pi_tERPCHAR     array of characteristics if available
-- @param pio_EC          ERP_CONTROL entry as context
--
-- @throws       multiple from called functionality
--
-- =========================================================================
PROCEDURE bookSOAssignRcv(
  pi_tMAT                       IN     tabMAT.typTabRow
 ,pi_tERP_GMDATA                IN     tabERP_GMDATA.typTabRow
 ,pi_tERPCHAR                   IN     kmpERPDefPrj.typTabERPCHAR
 ,pio_EC                        IN OUT ERP_CONTROL%ROWTYPE
);


-- =========================================================================
END kmpGoodsMvtRcvPrx;
/
