CREATE OR REPLACE PACKAGE kmpSAPMMGoodsMvtRcvPrj AS
-- =========================================================================
--              Copyright (C) 2015 PSI Metals
--
-- PACKAGE:     kmpSAPMMGoodsMvtRcvPrj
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
--  PROCEDURE bookGoodsMvtRcv
--  PROCEDURE errorGoodsMvtRcv
--  PROCEDURE getAction4Receive

-- =========================================================================
--
-- PROCEDURE:    getAction4Receive
--
-- DESCRIPTION:  retrieves the Action for receiving the telegram GoodsMvtRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'getAction4Receive'
--               - Condition   = {pio_EC.MessageType}='GoodsMvtRcv'
--               - !!! SeqNo > SeqNo for default handler type 'kmpERPControlPrj.getAction4Receive'
--
-- HISTORY:     PESPLSQL 2015-01-26 pre-generated
--              wf 2015-01-26  coded
--
-- @param pio_EC   ERP_control entry received
--
-- @throws  - gloErr4ERP.MoveTypeUnknown
--            if no entry can be found in DDSAP_ACTION related to Movetype from SAP
--
-- =========================================================================
PROCEDURE getAction4Receive(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    bookGoodsMvtRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               GoodsMvtRcv
--
--
-- HISTORY:      PESPLSQL 2015-01-26 pre-generated
--               wf 2015-01-26 coded
--               wf 2021-01-19 pi_tERPChar COM_ERPSIBB-1659
--
-- @param pi_tMAT          array of MAT structures (SAPSTD expects single Mat inside)
-- @param pi_tERP_GMData   array of ERP_GMDATA structures (SAPSTD expects single structure inside)
-- @param pi_tERPCHAR     array of characteristics if available
-- @param pio_EC           ERP_CONTROL entry as context
--
-- @throws       multiple from called functionality
--
-- =========================================================================
PROCEDURE bookGoodsMvtRcv(
  pi_tMAT                       IN     tabMAT.typTabRow
 ,pi_tERP_GMDATA                IN     tabERP_GMDATA.typTabRow
 ,pi_tERPCHAR                   IN     kmpERPDefPrj.typTabERPCHAR
 ,pio_EC                        IN OUT ERP_CONTROL%ROWTYPE

)
;

-- =========================================================================
--
-- PROCEDURE:    bookLocationChangeRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               LocationChangeRcv
--
-- HISTORY:      apatra 2023-10-24 created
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
-- HISTORY:      apatra 2023-10-24 created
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
--
-- PROCEDURE:    errorGoodsMvtRcv
--
-- DESCRIPTION:  error handling for telegram GoodsMvtRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'postTlgReceiveError'
--
--
-- HISTORY:      PESPLSQL 2015-01-26 generated
--               wf 2015-04-10 coded
--
-- @param pio_EC  ERP_CPONTROL entry
--
--
-- @throws       none
--
-- =========================================================================
PROCEDURE errorGoodsMvtRcv(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    postGoodsMvtRcv
--
-- DESCRIPTION:  post handling for telegram GoodsMvtRcv (optional)
--               can be called by Glo_HandlerList configuration to
--               - ContextName = 'ERP'
--               - HandlerType = 'postTlgReceive'
--
-- HISTORY:      ERP_SIBBNEXTRELEASE 2016-10-18 15:20 generated pre-code -- <<< SIBB-CUSTOMIZE >>>
--
-- @param        generated
--
-- @throws       none
--
-- =========================================================================
PROCEDURE postGoodsMvtRcv(
  pio_EC            IN OUT ERP_CONTROL%ROWTYPE
);

-- =========================================================================
--
-- PROCEDURE:   setSMCLager4GIShippedReverse
--
-- DESCRIPTION: Procedure sets the storage location for the goods receipt of
--              a stock manged material amount received
--              by a reversed goods issue shipped from SAP
--              from the last stock journal goods issue entry for the batch
--
-- USAGE:       Glo_HandlerList entry for
--              ContextName = 'ContextSMC'
--              HandlerType = 'preGoodsReceipt'
--              HandlerName = kmpSAPMMGoodsMvtRcvPrj.setSMCLager4GIShippedReverse
--              SEQNO       = 1
--              Condition   = gloERPUtils.isERPSubSystemReceive(
--                                pi_SubSystem => {pi_SMCCtx.vEK.SubSystem})
--
--
-- HISTORY:     wf 2019-11-23 created
--
-- @param pi_SMCCtx   Processing context for GLO_Handlers of stock managed materials
-- @param pio_Batch   PSI batch  row for the stock managed material to get a goods receipt
-- @param pio_Lager   PSI lager row to receipt the material amount to
--
-- @throws none
--
-- =========================================================================
PROCEDURE setSMCLager4GIShippedReverse (
  pi_SMCCtx   IN     kmpSMC.typSMCctx
 ,pio_Batch   IN OUT BATCH%ROWTYPE
 ,pio_Lager   IN OUT LAGER%ROWTYPE
);
-- =========================================================================
END kmpSAPMMGoodsMvtRcvPrj;
/
