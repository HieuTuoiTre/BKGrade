$node1Dir = "C:\apache-tomcat-9.0.123"
$node2Dir = "C:\tomcat-node-2"

Write-Host "=== Dung Tomcat Node 1 (:8080) ===" -ForegroundColor Yellow
cmd /c "set CATALINA_HOME=$node1Dir&& set CATALINA_BASE=$node1Dir&& `"$node1Dir\bin\shutdown.bat`"" | Out-Null

Write-Host "=== Dung Tomcat Node 2 (:8081) ===" -ForegroundColor Yellow
cmd /c "set CATALINA_HOME=$node2Dir&& set CATALINA_BASE=$node2Dir&& `"$node2Dir\bin\shutdown.bat`"" | Out-Null

Write-Host "Da gui lenh dung ca 2 Node Tomcat." -ForegroundColor Green
