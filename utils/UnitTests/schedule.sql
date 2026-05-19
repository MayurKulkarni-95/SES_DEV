WHENEVER SQLERROR EXIT -1

define tests = &1
define threads = &2
define logLevel = &3

set echo off
set feedback off

variable ret number 

EXECUTE :ret := gloTestRT.schedule('&tests', pi_task4Pkg=>TRUE, pi_wait=>FALSE, pi_threads=>&threads, pi_LogLevel=>&logLevel)
 
exit :ret

  
