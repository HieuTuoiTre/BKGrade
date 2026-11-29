$ErrorActionPreference = "Stop"

$node1Dir = "C:\apache-tomcat-9.0.123"
$node2Dir = "C:\tomcat-node-2"
$apacheExe = "C:\xampp\apache\bin\httpd.exe"

Write-Host "=== Kiem tra cu phap Apache XAMPP ===" -ForegroundColor Cyan
& $apacheExe -t
if ($LASTEXITCODE -ne 0) {
    throw "Cau hinh Apache co loi!"
}

Write-Host "=== Khoi dong Tomcat Node 1 (:8080) ===" -ForegroundColor Green
Start-Process -FilePath "cmd.exe" -ArgumentList "/c", "set CATALINA_HOME=$node1Dir&& set CATALINA_BASE=$node1Dir&& `"$node1Dir\bin\catalina.bat`" start" -WindowStyle Minimized

Write-Host "=== Khoi dong Tomcat Node 2 (:8081) ===" -ForegroundColor Green
Start-Process -FilePath "cmd.exe" -ArgumentList "/c", "set CATALINA_HOME=$node2Dir&& set CATALINA_BASE=$node2Dir&& `"$node2Dir\bin\catalina.bat`" start" -WindowStyle Minimized

$apacheListening = Get-NetTCPConnection -State Listen -LocalPort 80 -ErrorAction SilentlyContinue
if (-not $apacheListening) {
    Write-Host "=== Khoi dong Apache XAMPP (:80) ===" -ForegroundColor Green
    Start-Process -FilePath $apacheExe -WorkingDirectory "C:\xampp\apache" -WindowStyle Hidden
} else {
    Write-Host "Apache dang chay tren cong 80. Neu ban vua sua httpd.conf, hay Restart Apache trong XAMPP Control Panel." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Cum can bang tai da san sang:" -ForegroundColor Cyan
Write-Host "  - Trang chu (Load Balanced): http://localhost/grade-calculator"
Write-Host "  - Quan tri Balancer Manager: http://localhost/balancer-manager"
Write-Host "  - Node 1 truc tiep:          http://localhost:8080/grade-calculator"
Write-Host "  - Node 2 truc tiep:          http://localhost:8081/grade-calculator"
