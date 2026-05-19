CREATE OR REPLACE PACKAGE kmpODDomSyncPrx AS
-- ===========================================================================
--
-- Copyright (C) 2023 PSI Metals
--
-- PACKAGE:     kmpODDomSyncPrx
--
-- DESCRIPTION: Create OD Domains 
--
--
-- ===========================================================================

-- global constants

USER_NAME_RD4PSI CONSTANT VARCHAR2(10):= 'RD4PSI';
USER_NAME_CUST CONSTANT VARCHAR2(20):= 'MD_LOADER';

-- ---------------

-- global types
-- ---------------

-- global variables
-- ---------------
DOMAIN_TYPE_ERP_CUST CONSTANT VARCHAR2(30):= 'ERP_CUST';
DOMAIN_TYPE_GENERAL_ELEM CONSTANT VARCHAR2(30):= 'GENERAL_ELEM';
-- ===========================================================================
--
-- PROCEDURE:   syncDomFm2Od
--
-- DESCRIPTION: Syncronise new Domains from FM 2 OD
--
-- ===========================================================================
PROCEDURE syncDomFm2Od(    
    pi_DomId    PPC.PPC_MD_DOMAINS.DOM_ID%TYPE, 
    pi_DomType  VARCHAR2);

END kmpODDomSyncPrx;