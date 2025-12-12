@echo off
set gui=1
TITLE CHD converter
mode 70,30
color F0
echo ---------------------------------------------------------------------
echo                          CHD convert Helper
echo ---------------------------------------------------------------------
echo.
echo If you double click the .bat file you can drag/drop and convert any
echo file from your computer.
echo.
echo If you want to convert multiple files, paste them in the same
echo directory of 'convertHelper.bat' and drop them in the .bat file 
echo (without opening it).
echo.
echo        Supported files: .chd .cue .toc .nrg .gdi .iso .cdr
echo         CHD files can be created using the chdman program
echo                (developed by the MAME project)
echo                https://www.mankier.com/1/chdman
echo ---------------------------------------------------------------------
echo.


if not exist CHDfiles mkdir CHDFiles

for %%a in (%*) do  (
	set gui=0
	echo Converting:
	echo %%a 
	echo To: "CHDFiles\%%~na.chd"
	chdman createcd -i %%a -o "CHDFiles\%%~na.chd"
	echo.
)

IF %gui%==1 (
	echo "Drag&drop a single file here and press enter:"
    set /p fn=
	goto convertFile
)
:convertFile
for %%F in (%fn%) do set file=%%~nF
chdman createcd -i %fn% -o "CHDFiles\%file%.chd"

pause