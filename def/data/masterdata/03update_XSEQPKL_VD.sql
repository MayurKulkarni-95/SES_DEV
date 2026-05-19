-- Code to update DISPLAYTEXT for Pickle Schedule Report ---
-- 03/10/2024 AMDC ---------------
Update DD_ATTR
set FLAGISDISPLAYTEXT = 'Y'
where OBJNAME = 'XSEQPKL_VD'
and ATTRNAME = 'PG_ID';

BEGIN
  kmpDDGenOnl.FILLDDONLTABS('XSEQPKL_VD');
END;

COMMIT;