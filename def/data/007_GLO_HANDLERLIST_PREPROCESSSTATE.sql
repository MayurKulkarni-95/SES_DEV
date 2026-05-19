-- ===========================================================================
--
-- Copyright (C) 2017 PSI Metals
--
-- SCRIPT:      007_GLO_HANDLERLIST_PREPROCESSSTATE
--
-- DESCRIPTION: 
--
-- HISTORY:     lgs 2023-10-19 created
--
-- last update $Author: lgoulart $ $Date:: 2023-10-23 23:43:41 +0530 #$ $Revision: 1266 $
--
-- ===========================================================================

INSERT INTO GLO_HANDLERLIST(CONTEXTNAME, HANDLERTYPE, HANDLERNAME, FLAGACTIV, FLAGCATCHEXCEPTION, FLAGPRIMARY, SEQNO, CONDITION, SYSTEM)
VALUES ('GenericArbPESL2', 'BookL2Tlg', 'kmpProcessStateL22PESPrx.preBookProcessStateL22PES', 'Y', 'N', 'Y', '2', '{pi_TlgType} = tlgPESxL2.TLG_ProcessStateL22PES', 'PESMD');