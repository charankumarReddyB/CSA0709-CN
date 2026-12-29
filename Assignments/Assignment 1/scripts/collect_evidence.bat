@echo off
rem Run on your own Windows PC. Usage: collect_evidence.bat LOCAL_GATEWAY_IP
if "%1"=="" (echo Give your gateway IP, e.g. collect_evidence.bat 192.168.1.1 & exit /b)
set OUT=evidence_%RANDOM%.txt
echo %DATE% %TIME% > %OUT%
ipconfig /all >> %OUT%
netsh wlan show interfaces >> %OUT%
powershell -Command "Get-NetAdapter | Format-Table Name,Status,LinkSpeed,FullDuplex,MacAddress" >> %OUT%
for %%H in (%1 www.iitd.ac.in www.mit.edu) do (
  echo ===== %%H ===== >> %OUT%
  ping -n 30 %%H >> %OUT%
  tracert %%H >> %OUT%
)
echo Saved %OUT%
