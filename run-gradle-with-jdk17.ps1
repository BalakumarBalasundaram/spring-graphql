<#
PowerShell helper: Run the Gradle wrapper for this project using a specific JDK 17 without changing
system environment variables. Edit the $jdkPath variable below to point to your JDK 17 root.

Usage examples (PowerShell):
  # one-off run (bootRun):
  .\run-gradle-with-jdk17.ps1 -Task bootRun
  # build jar:
  .\run-gradle-with-jdk17.ps1 -Task bootJar
  # run a custom gradle task with no daemon:
  .\run-gradle-with-jdk17.ps1 -Task check -NoDaemon
#>
param(
    [string]$Task = 'bootRun',
    [string]$JdkPath = 'C:/Program Files/Adoptium/jdk-17',
    [switch]$NoDaemon
)

# Validate JDK path
$javaExe = Join-Path $JdkPath 'bin/java.exe'
if (-not (Test-Path $javaExe)) {
    Write-Error "java.exe not found at $javaExe. Edit the script or pass -JdkPath with the correct JDK 17 path."
    exit 1
}

# Show which java we will use
& $javaExe -version

$envBackup = @{JAVA_HOME = $Env:JAVA_HOME}
$Env:JAVA_HOME = $JdkPath
$arg = "-Dorg.gradle.java.home=$JdkPath"
$daemonFlag = ''
if ($NoDaemon) { $daemonFlag = '--no-daemon' }

$gradlew = Join-Path $PSScriptRoot 'gradlew.bat'
if (-not (Test-Path $gradlew)) { $gradlew = Join-Path $PSScriptRoot 'gradlew' }

$cmd = "& `$gradlew $arg $daemonFlag $Task"
# Run the gradle wrapper with the overridden JAVA_HOME for this process only
# Use Start-Process to ensure the child process sees env vars correctly
$startInfo = @{FilePath = $gradlew; ArgumentList = @($arg, $daemonFlag, $Task); WorkingDirectory = $PSScriptRoot; NoNewWindow = $true; Wait = $true}

Start-Process @startInfo

# Restore JAVA_HOME in current session
if ($envBackup.JAVA_HOME) { $Env:JAVA_HOME = $envBackup.JAVA_HOME } else { Remove-Item Env:JAVA_HOME -ErrorAction SilentlyContinue }
