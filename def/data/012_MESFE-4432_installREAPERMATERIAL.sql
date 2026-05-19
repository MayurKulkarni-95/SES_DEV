DECLARE
-- <<< PRJ-CUSTOMIZE >>>  -- check variable contents and modify as needed
  vIpcConsumer    glo_IpcDisp.ProcName%TYPE := 'PSI_REAPER_MATERIAL_GEN';
  vTlgConsumer    glo_IpcDisp.ProcName%TYPE := 'PSI_REAPER_MATERIAL_ARB';
  vSenderOfTlg    glo_TlgDisp.Handler%TYPE := 'REAPERMATE';
  vSystem         glo_tlgDisp.System%TYPE := 'PRJMD';
  vFlagIsActive   VARCHAR2(1) := 'Y';
  vSendingQueue   tc_queues.QUEUE_NAME%TYPE := 'TCQ_REAPER_MATERIAL_S';
  vReceiveQueue   tc_queues.QUEUE_NAME%TYPE := 'TCQ_REAPER_MATERIAL_R';
BEGIN
  -- GLO_IPCDISP
  -- ==========================================================================
  INSERT INTO GLO_IPCDISP( PROCNAME, IPCCODE, ISACTIVE, HANDLER, ERRORHANDLER, USERCOMMENT, RETRYCOUNTMAX, SYSTEM)
   VALUES(
    vIpcConsumer,UPPER('GENTLGREAPERMATERIAL'),vFlagIsActive,'kmpREAPERMATERIALGenPrx.dispatch','kmpREAPERMATERIALGenPrx.onError'
    ,'handler of ipcConsumer for interface REAPERMATERIAL',NULL,vSystem
        );

  -- GLO_TLGDISP
  -- ==========================================================================

  -- GLO_TLGDISPSEND
  -- ==========================================================================
INSERT INTO GLO_TLGDISPSEND( TLGID, SENDER, RECEIVER, QUEUENAME, FLAGISACTIVE, SENDCONDITION, REPLACECONTENT, SYSTEM)
  VALUES( 'Reaper', vIpcConsumer, vSenderOfTlg, vSendingQueue, vFlagIsActive, NULL, NULL, vSystem);

  -- GLO_ENV
  -- ==========================================================================
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vTlgConsumer, 'GLOLOG_TARGET', 'S', vSystem);
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vTlgConsumer, 'GLOLOG_LOGLEVEL', '9', vSystem);
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vTlgConsumer, 'tlgConsumer.ipcConsumer', vIpcConsumer, vSystem);
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vTlgConsumer, 'tlgConsumer.logToSource', 'Y', vSystem);
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vTlgConsumer, 'tlgConsumer.queue', vReceiveQueue, vSystem);
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vTlgConsumer, 'GLOENV_TEMPLATE_PROCNAME', 'TEMPLATE_PSI_TLGCONSUMER', vSystem);

  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vIpcConsumer, 'GLOLOG_TARGET', 'S', vSystem);
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vIpcConsumer, 'GLOLOG_LOGLEVEL', '9', vSystem);
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vIpcConsumer, 'ipcConsumer.receiver', vSenderOfTlg, vSystem);
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vIpcConsumer, 'ipcConsumer.sender', 'PSI', vSystem);
  INSERT INTO GLO_ENV( PROCNAME, NAME, VALUE, SYSTEM) VALUES( vIpcConsumer, 'GLOENV_TEMPLATE_PROCNAME', 'TEMPLATE_PSI_IPCCONSUMER', vSystem);
END;
/
COMMIT;

-- final NOP command
BEGIN NULL; END;
/

