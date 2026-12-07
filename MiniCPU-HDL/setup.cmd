@echo off
setlocal
pushd "%~dp0" || exit /b 1

set "toolsDir=%CD%\.tools"
set "jdkDir=%toolsDir%\jdk-17"
set "javaExe=%jdkDir%\bin\java.exe"
set "jdkZip=%toolsDir%\temurin-17-windows-x64.zip"
set "sbtVersion="
for /f "tokens=2 delims==" %%V in ('findstr /b /l "sbt.version=" "project\build.properties"') do set "sbtVersion=%%V"
if not defined sbtVersion goto failure
set "launcher=%toolsDir%\sbt-launch-%sbtVersion%.jar"
if not exist "%toolsDir%\." mkdir "%toolsDir%" || goto failure

if not exist "%javaExe%" call :installJdk || goto failure
if not exist "%jdkDir%\bin\javac.exe" call :installJdk || goto failure
call :download "https://repo.maven.apache.org/maven2/org/scala-sbt/sbt-launch/%sbtVersion%/sbt-launch-%sbtVersion%.jar" "%launcher%" || goto failure

if "%~1"=="" (
    call :runSbt "runMain si100b.GenerateHalfAdder"
) else (
    call :runSbt %*
)
set "result=%errorlevel%"
popd
exit /b %result%

:failure
popd
exit /b 1

:installJdk
echo Preparing Eclipse Temurin JDK 17...
call :download "https://api.adoptium.net/v3/binary/latest/17/ga/windows/x64/jdk/hotspot/normal/eclipse" "%jdkZip%" || exit /b 1
if not exist "%jdkDir%\." mkdir "%jdkDir%" || exit /b 1
tar.exe -xf "%jdkZip%" --strip-components 1 -C "%jdkDir%" || exit /b 1
if not exist "%javaExe%" exit /b 1
if not exist "%jdkDir%\bin\javac.exe" exit /b 1
exit /b 0

:download
if exist "%~2" exit /b 0
curl.exe --fail --location --silent --show-error --connect-timeout 15 --max-time 300 --output "%~2.partial" "%~1"
if errorlevel 1 (
    if exist "%~2.partial" del "%~2.partial"
    echo Download failed: %~1 1>&2
    exit /b 1
)
move /y "%~2.partial" "%~2" >nul
exit /b %errorlevel%

:runSbt
set "JAVA_HOME=%jdkDir%"
set "PATH=%jdkDir%\bin;%PATH%"
set "COURSIER_CACHE=%toolsDir%\coursier"
set "TEMP=%toolsDir%\tmp"
set "TMP=%TEMP%"
if not exist "%TEMP%\." mkdir "%TEMP%" || exit /b 1
"%javaExe%" ^
    "-Dsbt.global.base=%toolsDir%\sbt-global" ^
    "-Dsbt.boot.directory=%toolsDir%\sbt-boot" ^
    "-Dsbt.ivy.home=%toolsDir%\ivy" ^
    "-Dsbt.coursier.home=%COURSIER_CACHE%" ^
    "-Djava.io.tmpdir=%TEMP%" ^
    "-Dsbt.repository.config=%CD%\project\repositories" ^
    -Dsbt.override.build.repos=true ^
    -Dsbt.supershell=false ^
    -jar "%launcher%" %*
exit /b %errorlevel%

