@echo off
title Free Version // Ro-Tool // V.10.0
chcp 65001 >nul
cls

:menu
echo.
echo.                                      ▄▄▄        ▄▄▄▄▄            ▄▄▌      
echo.                                      ▀▄ █·▪     •██  ▪     ▪     ██•      
echo.                                      ▐▀▀▄  ▄█▀▄  ▐█.▪ ▄█▀▄  ▄█▀▄ ██▪      
echo.                                      ▐█•█▌▐█▌.▐▌ ▐█▌·▐█▌.▐▌▐█▌.▐▌▐█▌▐▌    
echo.                                      .▀  ▀ ▀█▄▀▪ ▀▀▀  ▀█▄▀▪ ▀█▄▀▪.▀▀▀      
echo.
echo.                                         Free version // V.10.0
echo.
echo.                                         01. DDoS Tool
echo.                                         02. City ^& Country Logger
echo.                                         03. IP Grabber
echo.                                         04. Exact Location Grabber
echo.                                         05. Device Grabber
echo.                                         06. Full Name Grabber
echo.                                         07. Phone Number Grabber
echo.

:prompt
set /p option="                                          > "

if /i "%option%"=="1" goto ddos
if /i "%option%"=="01" goto ddos
if /i "%option%"=="DDoS Tool" goto ddos

if /i "%option%"=="2" goto city
if /i "%option%"=="02" goto city
if /i "%option%"=="City & Country Logger" goto city

if /i "%option%"=="3" goto ipgrab
if /i "%option%"=="03" goto ipgrab
if /i "%option%"=="IP Grabber" goto ipgrab

if /i "%option%"=="4" goto location
if /i "%option%"=="04" goto location
if /i "%option%"=="Exact Location Grabber" goto location

if /i "%option%"=="5" goto device
if /i "%option%"=="05" goto device
if /i "%option%"=="Device Grabber" goto device

if /i "%option%"=="6" goto fullname
if /i "%option%"=="06" goto fullname
if /i "%option%"=="Full Name Grabber" goto fullname

if /i "%option%"=="7" goto phone
if /i "%option%"=="07" goto phone
if /i "%option%"=="Phone Number Grabber" goto phone

echo Invalid option!
goto prompt


:ddos
set /p user="Username: "
echo Performing Ping Flood on %user%..

set /a delay=%random% %% 3 + 5
timeout /t %delay% >nul

echo Flood Ping complete on %user%.
echo.
goto prompt


:city
set /p user="Username: "
setlocal enabledelayedexpansion

set /a c=%random% %% 5 + 1

if %c%==1 (
    set country=USA
    set cities=New_York Los_Angeles Chicago Houston Miami Dallas Boston Seattle Denver Atlanta
)
if %c%==2 (
    set country=Germany
    set cities=Berlin Munich Hamburg Cologne Frankfurt Stuttgart Leipzig Bremen Dresden Hanover
)
if %c%==3 (
    set country=Japan
    set cities=Tokyo Osaka Kyoto Hiroshima Nagoya Sapporo Fukuoka Kobe Yokohama Sendai
)
if %c%==4 (
    set country=Brazil
    set cities=Rio_de_Janeiro Sao_Paulo Salvador Brasilia Recife Fortaleza Curitiba Manaus Porto_Alegre Belo_Horizonte
)
if %c%==5 (
    set country=UK
    set cities=London Manchester Birmingham Liverpool Leeds Bristol Glasgow Edinburgh Cardiff Belfast
)

set i=0
for %%a in (%cities%) do (
    set /a i+=1
    set city[!i!]=%%a
)
set /a pick=%random% %% i + 1
set city=!city[%pick%]!
set city=!city:_= !

echo Country: %country%
echo City: %city%
echo.

endlocal
goto prompt


:ipgrab
set /p user="Username: "
set /a oct1=%random% %% 256
set /a oct2=%random% %% 256
set /a oct3=%random% %% 256
set /a oct4=%random% %% 256

echo IP: %oct1%.%oct2%.%oct3%.%oct4%
echo.
goto prompt


:location
set /p user="Username: "
setlocal enabledelayedexpansion

set /a c=%random% %% 5 + 1

if %c%==1 (
    set country=USA
    set cities=New_York Los_Angeles Chicago Houston Miami
    set streets=Main_St 5th_Ave Elm_St Maple_St Oak_St
)
if %c%==2 (
    set country=Germany
    set cities=Berlin Munich Hamburg Cologne Frankfurt
    set streets=Bahnhofstrasse Lindenstrasse Hauptstrasse Gartenweg Schulstrasse
)
if %c%==3 (
    set country=Japan
    set cities=Tokyo Osaka Kyoto Hiroshima Nagoya
    set streets=Shinjuku_St Akihabara_Ave Sakura_Road Ueno_Park_St Ginza_Boulevard
)
if %c%==4 (
    set country=Brazil
    set cities=Rio_de_Janeiro Sao_Paulo Salvador Brasilia Recife
    set streets=Avenida_Paulista Rua_das_Flores Rua_Verde Rua_do_Sol Rua_Nova
)
if %c%==5 (
    set country=UK
    set cities=London Manchester Birmingham Liverpool Leeds
    set streets=High_Street Oxford_Street Baker_Street Kings_Road Queens_Avenue
)

set i=0
for %%a in (%cities%) do (
    set /a i+=1
    set city[!i!]=%%a
)
set /a pick=%random% %% i + 1
set city=!city[%pick%]!
set city=!city:_= !

set j=0
for %%b in (%streets%) do (
    set /a j+=1
    set street[!j!]=%%b
)
set /a pick2=%random% %% j + 1
set street=!street[%pick2%]!
set street=!street:_= !

set /a house=%random% %% 200 + 1

set /a oct1=%random% %% 256
set /a oct2=%random% %% 256
set /a oct3=%random% %% 256
set /a oct4=%random% %% 256

echo Country: %country%
echo City: %city%
echo Address: %street% %house%
echo IP: %oct1%.%oct2%.%oct3%.%oct4%
echo.

endlocal
goto prompt


:device
set /p user="Username: "
setlocal enabledelayedexpansion

set pc=Windows_10 Windows_11_Home Windows_11_Pro Ubuntu_22.04 MacOS_Sonoma
set phones=iPhone_14 iPhone_15_Pro_Max Samsung_S23_Ultra Samsung_A15 Google_Pixel_8
set tablets=iPad_Pro_2024 Samsung_Galaxy_Tab_S9 Lenovo_Tab_P11

set /a cat=%random% %% 3 + 1
if %cat%==1 ( set list=%pc% )
if %cat%==2 ( set list=%phones% )
if %cat%==3 ( set list=%tablets% )

set i=0
for %%d in (%list%) do (
    set /a i+=1
    set device[!i!]=%%d
)
set /a pick=%random% %% i + 1
set device=!device[%pick%]!
set device=!device:_= !

echo Device: %device%
echo.

endlocal
goto prompt


:fullname
set /p user="Username: "
setlocal enabledelayedexpansion

set names=John_Smith Jane_Doe Michael_Johnson Sarah_Williams David_Brown Emily_Davis Daniel_Miller Laura_Wilson James_Moore Olivia_Taylor
set names=%names% William_Anderson Sophia_Thomas Benjamin_Jackson Mia_White Alexander_Harris Isabella_Martin Ethan_Thompson Ava_Garcia Noah_Clark

set i=0
for %%n in (%names%) do (
    set /a i+=1
    set name[!i!]=%%n
)
set /a pick=%random% %% i + 1
set fullname=!name[%pick%]!
set fullname=!fullname:_= !

echo Name: %fullname%
echo.

endlocal
goto prompt


:phone
set /p user="Username: "
setlocal enabledelayedexpansion

set codes=+1 +44 +49 +33 +81 +61 +55 +34 +39 +46

set i=0
for %%c in (%codes%) do (
    set /a i+=1
    set code[!i!]=%%c
)
set /a pick=%random% %% i + 1
set cc=!code[%pick%]!

set /a n1=%random% %% 900 + 100
set /a n2=%random% %% 900 + 100
set /a n3=%random% %% 9000 + 1000

echo Phone: %cc% %n1%-%n2%-%n3%
echo.

endlocal
goto prompt
