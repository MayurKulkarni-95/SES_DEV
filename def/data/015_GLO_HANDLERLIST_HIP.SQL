Insert into GLO_HANDLERLIST (CONTEXTNAME,HANDLERTYPE,HANDLERNAME,FLAGACTIV,FLAGCATCHEXCEPTION,FLAGPRIMARY,SEQNO,CONDITION,DESCRIPTION,SYSTEM) 
values ('GenericAction4Metals','Perform','dlgMatListSndAMTmpl.handleMatListSnd','Y','N','Y',1,'{pi_DlgContext.ActionId} = ''SNDMATLIST''','Handle Sending Mat List to HIP.','PRJMD');
--Insert into GLO_HANDLERLIST (CONTEXTNAME,HANDLERTYPE,HANDLERNAME,FLAGACTIV,FLAGCATCHEXCEPTION,FLAGPRIMARY,SEQNO,CONDITION,DESCRIPTION,SYSTEM) 
--values ('GenericAction4Metals','CheckAndReadBeforeMapping','dlgMatListSndAMTmpl.checkMatListSnd','Y','N','Y',1,'{pi_DlgContext.ActionId} = ''SENDMATLIST''','Handle Sending Mat List to HIP.','PRJMD');
