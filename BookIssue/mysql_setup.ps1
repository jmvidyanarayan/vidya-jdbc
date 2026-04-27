$ErrorActionPreference = "Continue"
$logFile = "d:\programs\web\jsp\BookIssue\mysql_setup_log.txt"

"=== MySQL Setup Log ===" | Out-File $logFile
"Started: $(Get-Date)" | Out-File $logFile -Append

$mysqlDir = "C:\Program Files\MySQL\MySQL Server 8.4"
$dataDir = "$mysqlDir\data"

# Check if data dir already exists
if (Test-Path $dataDir) {
    "Data directory already exists, skipping init" | Out-File $logFile -Append
} else {
    "Initializing MySQL..." | Out-File $logFile -Append
    & "$mysqlDir\bin\mysqld.exe" --initialize-insecure 2>&1 | Out-File $logFile -Append
}

# Install as service
"Installing MySQL service..." | Out-File $logFile -Append
& "$mysqlDir\bin\mysqld.exe" --install MySQL84 2>&1 | Out-File $logFile -Append

# Start the service
"Starting MySQL service..." | Out-File $logFile -Append
net start MySQL84 2>&1 | Out-File $logFile -Append

"Completed: $(Get-Date)" | Out-File $logFile -Append
