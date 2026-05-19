WHENEVER SQLERROR EXIT -1

define runId=&1
define file=&2

variable ret number

set echo off
set feedback off
set linesize 9999
set trimspool on
set serveroutput on
set term off
spool &file create
EXECUTE :ret := gloTestRT.collectResults(&runId);
spool off
exit :ret

  
