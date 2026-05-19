CREATE OR REPLACE PACKAGE kmpFauPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpFauPrx
--
-- DESCRIPTION: Project specific function for PO handling.
--
-- last update $Author: vishal.panwar $ $Date:: 2025-10-17 13:46:36 +0530 #$ $Revision: 29236 $
--
-- ===========================================================================

-- global constants
-- ---------------
POREMARKS_HRORDER_USER    CONSTANT    VARCHAR2(50) := 'POREMARKS_HRORDER_USER';
POREMARKS_HRORDER_AUTO    CONSTANT    VARCHAR2(50) := 'POREMARKS_HRORDER_AUTO';
POREMARKS_PLORDER_USER    CONSTANT    VARCHAR2(50) := 'POREMARKS_PLORDER_USER';
POREMARKS_PLORDER_AUTO    CONSTANT    VARCHAR2(50) := 'POREMARKS_PLORDER_AUTO';
POREMARKS_MIXGRADES       CONSTANT    VARCHAR2(50) := 'POREMARKS_MIXGRADES';
POREMARKS_TRIAL           CONSTANT    VARCHAR2(50) := 'POREMARKS_TRIAL';
POREMARKS_ENDUSE          CONSTANT    VARCHAR2(50) := 'POREMARKS_ENDUSE';
POREMARKS_COIL            CONSTANT    VARCHAR2(50) := 'POREMARKS_COIL';

-- global types
-- ---------------

-- global variables
-- ---------------

-- ===========================================================================
--
-- PROCEDURE:   getMasterPO
--
-- DESCRIPTION: Gets the Master PO of another PO:
--   * If pi_FA_NR is NULL, it returns NULL.
--   * If pi_FA_NR is a rework PO and reworkPO.FA_NR = reworkPO.MasterPOID, it
--     returns NULL.
--   * If pi_FA_NR is a rework PO and reworkPO.FA_NR <> reworkPO.MasterPOID,
--     it loads MasterPOID.
--   * If pi_FA_NR is not a rework PO, it will load and return the PO with pi_FA_NR.
--
-- HISTORY:     aperez 2025-07-10 created
--
-- @param pi_FA_NR FA_NR to check
--
-- @throws none
--
-- ===========================================================================
FUNCTION getMasterPO (
  pi_FA_NR  IN    FAU.FA_NR%TYPE)
RETURN FAU%ROWTYPE;

-- ===========================================================================
--
-- PROCEDURE:   getPOStep
--
-- DESCRIPTION: Returns the FAG for the given FA_NR and AGTYP
--
-- ===========================================================================
FUNCTION getPOStep(
  pi_FA_NR   IN    FAG.FA_NR%TYPE,
  pi_AGTYP   IN    FAG.AGTYP%TYPE
) RETURN FAG%ROWTYPE;

-- ===========================================================================
--
-- PROCEDURE:   createDummyOrder
--
-- DESCRIPTION: Creates dummy order (DEMAND/TAP/TAUP) for schedule
--
-- ===========================================================================
PROCEDURE createDummyOrder(pi_PG_ID IN PG.PG_ID%TYPE);

-- =========================================================================
--
-- PROCEDURE:    updateScheduleWithDummyOrders
--
-- DESCRIPTION:  post handling for telegram ProdOrderOD2POL.
--               Link Dummy Orders to Schedule
--
-- =========================================================================
PROCEDURE updateScheduleWithDummyOrders(pio_EC IN OUT ERP_CONTROL%ROWTYPE);

-- ===========================================================================
--
-- FUNCTION:    getCustomerOrderNumber
--
-- DESCRIPTION: Gets the Customer order number from a Production
-- Order.
--
-- HISTORY:     mzietara 2024-11-14 created
-- ===========================================================================
FUNCTION getCustomerOrderNumber(
  pi_po     IN FAU.FA_NR%TYPE
) RETURN VARCHAR2;

-- ===========================================================================
--
-- FUNCTION:    getLeverageOrderNumberAndItem
--
-- DESCRIPTION: Gets the Leverage order number and Item from a Production
-- Order.
--
-- HISTORY:     aperez 2024-07-31 created
-- ===========================================================================
PROCEDURE getLeverageOrderNumberAndItem(
  pi_po     IN FAU.FA_NR%TYPE,
  po_number OUT VARCHAR2,
  po_item   OUT VARCHAR2);

-- ===========================================================================
--
-- FUNCTION:    getSalesOrderNumber
--
-- DESCRIPTION: Gets the Sales order number 
--
-- HISTORY:     aperez 2024-07-31 created
-- ===========================================================================
FUNCTION getSalesOrderNumber(
  pi_po     IN FAU.FA_NR%TYPE)
  RETURN TAP.ORDERID%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getSalesOrderItemNumber
--
-- DESCRIPTION: Gets the Sales order item number 
--
-- HISTORY:     aperez 2024-07-31 created
-- ===========================================================================
FUNCTION getSalesOrderItemNumber(
  pi_po     IN FAU.FA_NR%TYPE)
RETURN TAP.ORDERITEMID%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getSalesOrderNumberAndItem
--
-- DESCRIPTION: Gets the Sales order number and Item from a Production
-- Order.
--
-- HISTORY:     aperez 2024-07-31 created
-- ===========================================================================
PROCEDURE getSalesOrderNumberAndItem(
  pi_po     IN FAU.FA_NR%TYPE,
  po_number OUT TAP.ORDERID%TYPE,
  po_item   OUT TAP.ORDERITEMID%TYPE);

-- ===========================================================================
--
-- FUNCTION:    getFauFromSalesOrder
--
-- DESCRIPTION: Gets the FAU from the Sales order number and Item 
--
-- HISTORY:     aperez 2025-03-26 created
-- ===========================================================================
FUNCTION getFauFromSalesOrder(
  pi_number IN VARCHAR2,
  pi_item   IN VARCHAR2)
RETURN FAU%ROWTYPE;

-- ===========================================================================
--
-- FUNCTION:    isNonPrimeOrder
--
-- DESCRIPTION: Returns TRUE if SalesOrderItem is for non-prime order.
--              DEMANDITEMCHAR TIPEDCLI = 'ZB' , '24' or '25'
--
-- ===========================================================================
FUNCTION isNonPrimeOrder
(
  pi_AU_NR           IN TAUP.AU_NR%TYPE,
  pi_TAPVERSION      IN TAUP.TAPVERSION%TYPE
) RETURN BOOLEAN;

-- ===========================================================================
--
-- FUNCTION:    isPrimeOrder
--
-- DESCRIPTION: Returns FALSE if Pochar.TIPEDCLI =  {'ZB' , '24' or '25'}
--
-- ===========================================================================
FUNCTION isPrimeOrder (
  pi_FA_NR           IN FAU.FA_NR%TYPE
) RETURN BOOLEAN;

-- ===========================================================================
--
-- FUNCTION:    isTransformationOrder
--
-- DESCRIPTION: Returns TRUE if SalesOrderItem is for transformation order.
--              DEMANDITEMCHAR TIPEDCLI = '34'
--
-- ===========================================================================
FUNCTION isTransformationOrder
(
  pi_AU_NR           IN TAUP.AU_NR%TYPE,
  pi_TAPVERSION      IN TAUP.TAPVERSION%TYPE
) RETURN BOOLEAN;

-- ===========================================================================
--
-- FUNCTION:    getScheduledQuantity
--
-- DESCRIPTION: Returns the scheduled quantity in kg
--     
-- HISTORY:     sbarreras 2024-10-14 created        
--
-- ===========================================================================
FUNCTION getScheduledQuantity
(
  pi_FA_NR           IN PGZA.FA_NR_TGT%TYPE
) RETURN PGZA.GEWICHT%TYPE;

-- ===========================================================================
--
-- FUNCTION:    getOpenDemandPO
--
-- DESCRIPTION: Returns the OpenDemand of the PO
--     
-- HISTORY:     sbarreras 2025-01-31 created        
--
-- ===========================================================================
FUNCTION getOpenDemandPO
(
  pi_FA_NR       IN  FAU.FA_NR%TYPE
) RETURN NUMBER;

-- ===========================================================================
--
-- FUNCTION:    getCompletionStatusPO
--
-- DESCRIPTION: Returns the Completion Status of the PO
--     
-- HISTORY:     sbarreras 2025-01-31 created        
--
-- ===========================================================================
FUNCTION getCompletionStatusPO
(
  pi_FA_NR       IN  FAU.FA_NR%TYPE
) RETURN VARCHAR2;

-- ===========================================================================
--
-- PROCEDURE:   getPendingToInspect
--
-- DESCRIPTION: return the pending quantity to inspect in KG for the 
--              specified FA_NR.
--   That field contains coils that have already been laminated but are still 
--        WIP as they have some outstanding quality defect ("wait4QD" defect)
--
-- @param pi_FA_NR     Production order
--
-- @throws none
--
-- ===========================================================================
FUNCTION getPendingToInspect (
  pi_FA_NR IN POCHAR.POID%TYPE
) RETURN NUMBER;

-- ===========================================================================
--
-- PROCEDURE:   getPOIDForOrder
--
-- DESCRIPTION: Returns the FA_NR for the given AU_NR
--
-- ===========================================================================
FUNCTION getPOIDForOrder(
  pi_AU_NR   IN    FAU.AU_NR%TYPE
) RETURN FAU.FA_NR%TYPE;


-- ===========================================================================
--
-- PROCEDURE:   initializePORemarks
--
-- DESCRIPTION: initializes PO Remarks (Orders observations) as defined in MESSE-891.
-- This includes up to six remarks:
--     - POREMARKS_HRORDER_AUTO
--     - POREMARKS_HRORDER_USER
--     - POREMARKS_PLORDER_AUTO
--     - POREMARKS_PLORDER_USER
--     - POREMARKS_MIXGRADES
--     - POREMARKS_TRIES
--     - POREMARKS_ENDUSE
--     - POREMARKS_COIL
--
-- HISTORY:     aperez 2025-09-30 First creation
--
-- ===========================================================================
PROCEDURE initializePORemarks(
  pi_fa_nr      IN  FAU.FA_NR%TYPE
);

-- ===========================================================================
--
-- PROCEDURE:   getPORemark
--
-- DESCRIPTION: Retrieves a PO Remark from POREMARK_VD for the given FA_NR.
--
-- RETURN : the value assigned to that PO Remark and the given FA_NR.
--
-- HISTORY:     aperez 2025-10-07 First creation
--
-- ===========================================================================
FUNCTION getPORemark(
  pi_fa_nr          IN FAU.FA_NR%TYPE,
  pi_remark_type    IN GLO_ATTACHMENT.ATTR1%TYPE
)
RETURN GLO_ATTACHMENT.ATTTEXT%TYPE;


-- ===========================================================================
--
-- FUNCTION:    isDummyOrder
--
-- DESCRIPTION: Returns TRUE if FAU.AUFTRAGSART = CA
--
-- ===========================================================================
FUNCTION isDummyOrder (
  pi_FA_NR           IN FAU.FA_NR%TYPE
) RETURN BOOLEAN;

-- ===========================================================================
-- PROCEDURE:   closeUnusedDummyOrder
--
-- DESCRIPTION: If no coils/slabs are allocated to the dummy order then close it
--
-- USAGE:       Glo_HandlerList entry for
--              ContextName = 'MatActionPES'
--              HandlerType = 'postMatAction'
--              Condition   = '{pio_MatActionCtx.Action} = gloDefPES.MATACTION_DEALLOCATE'
--
-- ===========================================================================
PROCEDURE closeUnusedDummyOrder(
  pio_MatActionCtx    IN OUT  kmpPES.typMatActionPESCtx
);
-- ===========================================================================

END kmpFauPrx;
