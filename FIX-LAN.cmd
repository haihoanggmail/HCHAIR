@echo off
rem Tuy chon: app v0.7 tu mo firewall lan dau (hien hop UAC). Chay file nay (Administrator) neu muon mo thu cong.
netsh advfirewall firewall delete rule name="HACHIHI AIR" >nul 2>&1
netsh advfirewall firewall add rule name="HACHIHI AIR" dir=in action=allow protocol=TCP profile=any remoteip=LocalSubnet program="%~dp0dist\HACHIHI_AIR.exe"
if errorlevel 1 echo Run as administrator and verify dist path.
pause
