WHENEVER SQLERROR EXIT -1

define runId=&1

set echo off
set feedback off
set linesize 9999
set verify off
set serveroutput on
--set term off

EXECUTE gloTestRT.printTotals(&runId);

--DELETE FROM glo_TestTask WHERE RunId = &RunId
--/
COMMIT
/

exit 0

