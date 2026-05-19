Insert into GLO_HANDLERLIST (CONTEXTNAME,HANDLERTYPE,HANDLERNAME,FLAGACTIV,FLAGCATCHEXCEPTION,FLAGPRIMARY,SEQNO,CONDITION) 
values ('GenericAction4Metals','Perform','dlgMatWeightPrx.handleSettleInvalidWeight','Y','N','Y',1,'{pi_DlgContext.ActionId} = ''VALIDATEWEIGHT''')

Insert into GLO_HANDLERLIST (CONTEXTNAME,HANDLERTYPE,HANDLERNAME,FLAGACTIV,FLAGCATCHEXCEPTION,FLAGPRIMARY,SEQNO,CONDITION) 
values ('GenericAction4Metals','CheckAndReadBeforeMapping','dlgMatWeightPrx.checkWeight','Y','N','Y',1,'{pi_DlgContext.ActionId} = ''VALIDATEWEIGHT''')
