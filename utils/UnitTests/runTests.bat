@echo off
setlocal
SET me=%~n0

set Logon=%1
set TestPath=%2
set Threads=%3
set LogLevel=%4
set FileName=%5

if not defined Logon (
  echo %me%: Logon not specified. 
  goto SyntaxError
)

if not defined Testpath (
  echo %me%: tests not specified.
  goto SyntaxError
)

if not defined Threads (
  set /A Threads=4
)

if not defined LogLevel (
  set /A LogLevel=0
)

if not defined FileName (
  set FileName=JUnit
)

echo Logon: %Logon%
echo Tests: %Testpath% 

echo schedule test execution...
sqlplus -s -l %Logon% @schedule.sql %TestPath% %Threads% %LogLevel%
if %ERRORLEVEL% LSS 0 goto SqlError

set /A RunId=%ERRORLEVEL%

echo collect results...

:Loop
set /A Idx=%Idx% + 1	
sqlplus -s -l %Logon% @collectResults.sql %RunId% output%RunId%.tmp
If %ERRORLEVEL% LSS 0 (
  if exist output%RunId%.tmp (
    type output%RunId%.tmp
    del output%RunId%.tmp
  )
  goto SqlError
)
set /A TasksToReport=%ERRORLEVEL%

if exist output%RunId%.tmp (
  copy /Y output%RunId%.tmp %FileName%%Idx%.xml >nul
  del output%RunId%.tmp 
  echo created file %FileName%%Idx%.xml
) 
  echo unfinished tasks: %TasksToReport%
if %TasksToReport% EQU 0 (
  echo(
  sqlplus -s -l %Logon% @printTotals.sql %RunId%  
  goto EndLoop
)
goto Loop

:EndLoop
goto End

:SyntaxError
echo %me%: Syntax: %me% user/password@DB tests [threads] [logLevel] [ReportFile]
goto Error

:SqlError
echo %me%: SQL error
goto Error

:Error
echo exiting
exit /b 1

:End
echo Done.
exit /b 0

  
