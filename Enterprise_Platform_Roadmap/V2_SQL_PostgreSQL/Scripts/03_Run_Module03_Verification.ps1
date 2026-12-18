<#
.SYNOPSIS
    Executes the non-destructive Module  03 PostgreSQL data-quality
validation and automatically generates the raw log and PDF execution report.

.PROJECT
    Enterprise Banking Stress Testing Platform

.VERSION
    V2 SQL PostgreSQL

.MODULE
    03_Data_Validation

.DESCRIPTION
    This runner executes:
        03_Data_Validation.sql

    It does NOT rerun the original CREATE TABLE statement.

    Evidence generated:
        - Timestamped raw execution log
        - Timestamped HTML execution report
        - Timestamped PDF execution report
        - Latest log and PDF convenience copies
        - Start time, end time and readable duration
        - PostgreSQL/psql exit code
        - PASS/FAIL status
        - Actual PostgreSQL output

.NOTES
    Security:
        - No PostgreSQL password is stored in this script.
        - Authentication is handled by PostgreSQL/psql.
        - Use an approved PostgreSQL password mechanism such as pgpass,
          or enter the password when psql requests it.

    Safety:
        - The SQL verification is read-only.
        - No DROP, TRUNCATE, INSERT, UPDATE, DELETE or ALTER is run.
#>

[CmdletBinding()]
param
(
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$Database = "banking_stress_testing",

    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$Server = "localhost",

    [Parameter(Mandatory = $false)]
    [ValidateRange(1, 65535)]
    [int]$Port = 5432,

    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$DatabaseUser = "postgres"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# =====================================================================
# MODULE CONFIGURATION
# =====================================================================

$ProjectName = "Enterprise Banking Stress Testing Platform"
$VersionName = "V2 SQL PostgreSQL"
$ModuleNumber = "03"
$ModuleName = "Enterprise Portfolio Data Validation"
$ModuleTechnicalName = "03_Data_Validation"
$VerificationSqlFileName ="03_Data_Validation.sql"

# =====================================================================
# STANDARD V2 POSTGRESQL DIRECTORY ARCHITECTURE
# =====================================================================

# Current runner location:
# V2_SQL_PostgreSQL\Scripts

$ScriptRoot = $PSScriptRoot

if ([string]::IsNullOrWhiteSpace($ScriptRoot))
{
    $ScriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
}

# Resolve parent V2 directory

$V2Root = Split-Path -Parent $ScriptRoot

# Resolve standard V2 folders

$QueriesDirectory =
    Join-Path $V2Root "Queries"

$LogsDirectory =
    Join-Path $V2Root "Logs"

$ResultsDirectory =
    Join-Path $V2Root "Results"

$ScreenshotsDirectory =
    Join-Path $V2Root "Screenshots"

$TemporaryDirectory =
    Join-Path $V2Root "Temp"

# Module 03 data validation SQL

$VerificationSqlPath =
    Join-Path $QueriesDirectory $VerificationSqlFileName
$RunTimestamp =
    Get-Date -Format "yyyyMMdd_HHmmss"

$LogFileName =
    "${ModuleTechnicalName}_Log_${RunTimestamp}.txt"

$HtmlFileName =
    "${ModuleTechnicalName}_Results_${RunTimestamp}.html"

$PdfFileName =
    "${ModuleTechnicalName}_Results_${RunTimestamp}.pdf"

$LatestLogFileName =
    "${ModuleTechnicalName}_Log_Latest.txt"

$LatestPdfFileName =
    "${ModuleTechnicalName}_Results_Latest.pdf"

$LogPath =
    Join-Path $LogsDirectory $LogFileName

$HtmlPath =
    Join-Path $TemporaryDirectory $HtmlFileName

$PdfPath =
    Join-Path $ResultsDirectory $PdfFileName

$LatestLogPath =
    Join-Path $LogsDirectory $LatestLogFileName

$LatestPdfPath =
    Join-Path $ResultsDirectory $LatestPdfFileName

# =====================================================================
# SUPPORTING FUNCTIONS
# =====================================================================

function Write-Section
{
    param
    (
        [Parameter(Mandatory = $true)]
        [string]$Text
    )

    Write-Host ""
    Write-Host ("=" * 78) -ForegroundColor DarkCyan
    Write-Host $Text -ForegroundColor Cyan
    Write-Host ("=" * 78) -ForegroundColor DarkCyan
}

function ConvertTo-HtmlEncodedText
{
    param
    (
        [Parameter(Mandatory = $false)]
        [AllowEmptyString()]
        [string]$Text
    )

    if ($null -eq $Text)
    {
        return ""
    }

    return [System.Net.WebUtility]::HtmlEncode($Text)
}

function Get-PsqlExecutable
{
    $PsqlCommand =
        Get-Command "psql.exe" -ErrorAction SilentlyContinue

    if ($null -ne $PsqlCommand)
    {
        return $PsqlCommand.Source
    }

    $PossiblePaths = @(
        "C:\Program Files\PostgreSQL\18\bin\psql.exe",
        "C:\Program Files\PostgreSQL\17\bin\psql.exe",
        "C:\Program Files\PostgreSQL\16\bin\psql.exe",
        "C:\Program Files\PostgreSQL\15\bin\psql.exe",
        "C:\Program Files\PostgreSQL\14\bin\psql.exe"
    )

    foreach ($PossiblePath in $PossiblePaths)
    {
        if (Test-Path -LiteralPath $PossiblePath)
        {
            return $PossiblePath
        }
    }

    $PostgreSqlRoot =
        "C:\Program Files\PostgreSQL"

    if (Test-Path -LiteralPath $PostgreSqlRoot)
    {
        $DetectedPsql =
            Get-ChildItem `
                -Path $PostgreSqlRoot `
                -Filter "psql.exe" `
                -File `
                -Recurse `
                -ErrorAction SilentlyContinue |
            Sort-Object FullName -Descending |
            Select-Object -First 1

        if ($null -ne $DetectedPsql)
        {
            return $DetectedPsql.FullName
        }
    }

    throw @"
psql.exe could not be located.

Confirm that PostgreSQL client tools are installed and that psql.exe
is available either in PATH or under C:\Program Files\PostgreSQL.
"@
}

function Get-EdgeExecutable
{
    $RegistryPaths = @(
        "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe",
        "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe"
    )

    foreach ($RegistryPath in $RegistryPaths)
    {
        if (Test-Path -LiteralPath $RegistryPath)
        {
            $RegistryValue =
                Get-ItemProperty `
                    -LiteralPath $RegistryPath `
                    -ErrorAction SilentlyContinue

            if ($null -ne $RegistryValue)
            {
                $EdgePath = $RegistryValue.'(default)'

                if (
                    -not [string]::IsNullOrWhiteSpace($EdgePath) -and
                    (Test-Path -LiteralPath $EdgePath)
                )
                {
                    return $EdgePath
                }
            }
        }
    }

    $PossiblePaths = @(
        "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
        "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
        "$env:LOCALAPPDATA\Microsoft\Edge\Application\msedge.exe"
    )

    foreach ($PossiblePath in $PossiblePaths)
    {
        if (
            -not [string]::IsNullOrWhiteSpace($PossiblePath) -and
            (Test-Path -LiteralPath $PossiblePath)
        )
        {
            return $PossiblePath
        }
    }

    throw @"
Microsoft Edge could not be located.

The raw log will still be retained, but automatic PDF generation
requires Microsoft Edge on this Windows computer.
"@
}

function Convert-HtmlReportToPdf
{
    param
    (
        [Parameter(Mandatory = $true)]
        [string]$EdgeExecutable,

        [Parameter(Mandatory = $true)]
        [string]$InputHtmlPath,

        [Parameter(Mandatory = $true)]
        [string]$OutputPdfPath,

        [Parameter(Mandatory = $true)]
        [string]$EdgeProfilePath
    )

    if (Test-Path -LiteralPath $OutputPdfPath)
    {
        Remove-Item -LiteralPath $OutputPdfPath -Force
    }

    if (Test-Path -LiteralPath $EdgeProfilePath)
    {
        Remove-Item `
            -LiteralPath $EdgeProfilePath `
            -Recurse `
            -Force `
            -ErrorAction SilentlyContinue
    }

    New-Item `
        -ItemType Directory `
        -Path $EdgeProfilePath `
        -Force |
        Out-Null

    $ResolvedHtmlPath =
        (Resolve-Path -LiteralPath $InputHtmlPath).Path

    $HtmlUri =
        (New-Object System.Uri($ResolvedHtmlPath)).AbsoluteUri

    $EdgeArguments = @(
        "--headless"
        "--disable-gpu"
        "--no-pdf-header-footer"
        "--run-all-compositor-stages-before-draw"
        "--virtual-time-budget=3000"
        "--user-data-dir=`"$EdgeProfilePath`""
        "--print-to-pdf=`"$OutputPdfPath`""
        "`"$HtmlUri`""
    )

    $EdgeProcess =
        Start-Process `
            -FilePath $EdgeExecutable `
            -ArgumentList $EdgeArguments `
            -Wait `
            -PassThru `
            -WindowStyle Hidden

    $PdfWaitDeadline =
        (Get-Date).AddSeconds(15)

    while (
        -not (Test-Path -LiteralPath $OutputPdfPath) -and
        (Get-Date) -lt $PdfWaitDeadline
    )
    {
        Start-Sleep -Milliseconds 500
    }

    if (-not (Test-Path -LiteralPath $OutputPdfPath))
    {
        throw @"
Microsoft Edge completed, but the expected PDF was not created:

$OutputPdfPath

Edge exit code: $($EdgeProcess.ExitCode)
"@
    }

    $PdfFile =
        Get-Item -LiteralPath $OutputPdfPath

    if ($PdfFile.Length -eq 0)
    {
        throw "The generated PDF exists but is empty: $OutputPdfPath"
    }

    Remove-Item `
        -LiteralPath $EdgeProfilePath `
        -Recurse `
        -Force `
        -ErrorAction SilentlyContinue
}

# =====================================================================
# INITIALISE RUN STATUS
# =====================================================================

$ExecutionStartTime = Get-Date
$ExecutionEndTime = $null
$ExecutionDuration = $null

$PsqlExitCode = -1
$ExecutionStatus = "FAIL"
$FailureReason = ""
$PsqlOutputLines = @()
$PdfGenerationStatus = "NOT STARTED"
$RunnerExitCode = 1

# =====================================================================
# CREATE EVIDENCE DIRECTORIES
# =====================================================================

$RequiredDirectories = @(
    $LogsDirectory,
    $ResultsDirectory,
    $ScreenshotsDirectory,
    $TemporaryDirectory
)

foreach ($RequiredDirectory in $RequiredDirectories)
{
    if (-not (Test-Path -LiteralPath $RequiredDirectory))
    {
        New-Item `
            -ItemType Directory `
            -Path $RequiredDirectory `
            -Force |
            Out-Null
    }
}

# =====================================================================
# START EXECUTION
# =====================================================================

try
{
    Write-Section "MODULE 03 - POSTGRESQL DATA QUALITY VALIDATION"

    Write-Host "Project        : $ProjectName"
    Write-Host "Version        : $VersionName"
    Write-Host "Module         : $ModuleNumber - $ModuleName"
    Write-Host "Database       : $Database"
    Write-Host "Server         : $Server"
    Write-Host "Port           : $Port"
    Write-Host "Database user  : $DatabaseUser"
    Write-Host "SQL file       : $VerificationSqlPath"
    Write-Host "Start time     : $($ExecutionStartTime.ToString('yyyy-MM-dd HH:mm:ss.fff zzz'))"

    # -----------------------------------------------------------------
    # PRE-FLIGHT VALIDATION
    # -----------------------------------------------------------------

    Write-Section "PRE-FLIGHT VALIDATION"

    if (-not (Test-Path -LiteralPath $VerificationSqlPath))
    {
        throw "Verification SQL file not found: $VerificationSqlPath"
    }

    $PsqlExecutable =
        Get-PsqlExecutable

    Write-Host "psql executable: $PsqlExecutable" `
        -ForegroundColor Green

    Write-Host "SQL verification file found." `
        -ForegroundColor Green

    # -----------------------------------------------------------------
    # LOG HEADER
    # -----------------------------------------------------------------

    $LogHeader = @"
==============================================================================
ENTERPRISE BANKING STRESS TESTING PLATFORM
V2 SQL POSTGRESQL
MODULE 03 - ENTERPRISE PORTFOLIO DATA VALIDATION
NON-DESTRUCTIVE VERIFICATION EXECUTION LOG
==============================================================================

Project               : $ProjectName
Version               : $VersionName
Module number         : $ModuleNumber
Module name           : $ModuleName
Database              : $Database
Server                : $Server
Port                  : $Port
Database user         : $DatabaseUser
Verification SQL      : $VerificationSqlPath
Execution start time  : $($ExecutionStartTime.ToString("yyyy-MM-dd HH:mm:ss.fff zzz"))

------------------------------------------------------------------------------
POSTGRESQL EXECUTION OUTPUT
------------------------------------------------------------------------------

"@

    Set-Content `
        -LiteralPath $LogPath `
        -Value $LogHeader `
        -Encoding UTF8

    # -----------------------------------------------------------------
    # EXECUTE POSTGRESQL VERIFICATION
    # -----------------------------------------------------------------

    Write-Section "EXECUTING POSTGRESQL VERIFICATION"

    Write-Host "PostgreSQL may request the database password."
    Write-Host "The password is not written to the log or PDF."
    Write-Host ""

    $PsqlArguments = @(
        "-X"
        "-h", $Server
        "-p", $Port.ToString()
        "-U", $DatabaseUser
        "-d", $Database
        "-v", "ON_ERROR_STOP=1"
        "-f", $VerificationSqlPath
    )

    # Preserve the existing PowerShell error-handling preference.
$PreviousErrorActionPreference = $ErrorActionPreference

try
{
    # PostgreSQL NOTICE messages may arrive through stderr.
    # Capture them without treating informational messages as
    # terminating PowerShell errors.
    $ErrorActionPreference = "Continue"

    $PsqlOutputLines = @(
        & $PsqlExecutable @PsqlArguments 2>&1 |
            ForEach-Object {
                $_.ToString()
            } |
            Tee-Object `
                -FilePath $LogPath `
                -Append
    )

    # Capture the native executable exit code.
    $PsqlExitCode = $LASTEXITCODE
}
finally
{
    # Restore strict PowerShell error handling.
    $ErrorActionPreference = $PreviousErrorActionPreference
}

    if ($PsqlExitCode -ne 0)
    {
        throw "psql returned exit code $PsqlExitCode."
    }

    $ExecutionStatus = "PASS"
    $FailureReason = ""
    $RunnerExitCode = 0
}
catch
{
    $ExecutionStatus = "FAIL"
    $FailureReason = $_.Exception.Message
    $RunnerExitCode = 1

    $FailureMessage = @"

------------------------------------------------------------------------------
EXECUTION ERROR
------------------------------------------------------------------------------

$FailureReason
"@

    Add-Content `
        -LiteralPath $LogPath `
        -Value $FailureMessage `
        -Encoding UTF8

    Write-Host ""
    Write-Host "MODULE 03 VERIFICATION FAILED" `
        -ForegroundColor Red

    Write-Host $FailureReason `
        -ForegroundColor Red
}
finally
{
    # -----------------------------------------------------------------
    # FINAL EXECUTION METRICS
    # -----------------------------------------------------------------

    $ExecutionEndTime = Get-Date
    $ExecutionDuration =
        $ExecutionEndTime - $ExecutionStartTime

    $ReadableDuration =
        "{0:00}:{1:00}:{2:00}.{3:000}" -f `
            [math]::Floor($ExecutionDuration.TotalHours),
            $ExecutionDuration.Minutes,
            $ExecutionDuration.Seconds,
            $ExecutionDuration.Milliseconds

    $LogFooter = @"

------------------------------------------------------------------------------
EXECUTION SUMMARY
------------------------------------------------------------------------------

Execution status      : $ExecutionStatus
psql exit code        : $PsqlExitCode
Execution start time  : $($ExecutionStartTime.ToString("yyyy-MM-dd HH:mm:ss.fff zzz"))
Execution end time    : $($ExecutionEndTime.ToString("yyyy-MM-dd HH:mm:ss.fff zzz"))
Execution duration    : $ReadableDuration
Failure reason        : $FailureReason

Raw log path          : $LogPath
Expected PDF path     : $PdfPath

==============================================================================
END OF MODULE 03 VERIFICATION LOG
==============================================================================
"@

    Add-Content `
        -LiteralPath $LogPath `
        -Value $LogFooter `
        -Encoding UTF8

    Copy-Item `
        -LiteralPath $LogPath `
        -Destination $LatestLogPath `
        -Force

    # -----------------------------------------------------------------
    # BUILD HTML EXECUTION REPORT
    # -----------------------------------------------------------------

    try
    {
        $CompleteLogText =
            Get-Content `
                -LiteralPath $LogPath `
                -Raw `
                -Encoding UTF8

        $EncodedLogText =
            ConvertTo-HtmlEncodedText $CompleteLogText

        $EncodedFailureReason =
            ConvertTo-HtmlEncodedText $FailureReason

        $StatusCssClass =
            if ($ExecutionStatus -eq "PASS")
            {
                "status-pass"
            }
            else
            {
                "status-fail"
            }

        $HtmlReport = @"
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Module 0 PostgreSQL Verification Results</title>

<style>
    @page {
        size: A4;
        margin: 15mm;
    }

    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        color: #172033;
        background: #ffffff;
        font-family: "Segoe UI", Arial, sans-serif;
        font-size: 11pt;
        line-height: 1.45;
    }

    .header {
        padding: 22px 24px;
        margin-bottom: 20px;
        color: #ffffff;
        background: #17365d;
        border-radius: 8px;
    }

    .header h1 {
        margin: 0 0 8px 0;
        font-size: 23pt;
        line-height: 1.15;
    }

    .header p {
        margin: 3px 0;
        color: #dce8f5;
    }

    h2 {
        margin-top: 24px;
        margin-bottom: 9px;
        color: #1f4e78;
        font-size: 15pt;
        border-bottom: 2px solid #d5e4f1;
        padding-bottom: 5px;
    }

    .summary-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 10px;
        margin-bottom: 18px;
    }

    .card {
        padding: 12px 14px;
        border: 1px solid #ccd7e2;
        border-radius: 7px;
        background: #f7f9fc;
        break-inside: avoid;
    }

    .label {
        display: block;
        margin-bottom: 3px;
        color: #526276;
        font-size: 9pt;
        text-transform: uppercase;
        letter-spacing: 0.4px;
    }

    .value {
        display: block;
        font-weight: 600;
        overflow-wrap: anywhere;
    }

    .status-pass {
        color: #0b6b32;
        background: #e8f6ed;
        border-color: #9dcfae;
    }

    .status-fail {
        color: #a11b1b;
        background: #fdecec;
        border-color: #e3a8a8;
    }

    .status-text {
        font-size: 16pt;
        font-weight: 700;
    }

    .note {
        margin: 12px 0;
        padding: 12px 14px;
        background: #fff8df;
        border-left: 5px solid #d6a500;
        border-radius: 4px;
        break-inside: avoid;
    }

    .error-box {
        margin: 12px 0;
        padding: 12px 14px;
        color: #8d1717;
        background: #fdecec;
        border: 1px solid #e3a8a8;
        border-radius: 5px;
        overflow-wrap: anywhere;
    }

    pre {
        margin: 0;
        padding: 14px;
        color: #172033;
        background: #f4f6f8;
        border: 1px solid #cbd4dd;
        border-radius: 5px;
        font-family: Consolas, "Courier New", monospace;
        font-size: 7.7pt;
        line-height: 1.35;
        white-space: pre-wrap;
        overflow-wrap: anywhere;
    }

    .footer {
        margin-top: 24px;
        padding-top: 9px;
        color: #657487;
        border-top: 1px solid #ccd7e2;
        font-size: 8.5pt;
    }
</style>
</head>

<body>

<section class="header">
    <h1>Module 03 - PostgreSQL Data Quality Validation</h1>
    <p>$ProjectName</p>
    <p>$VersionName</p>
</section>

<h2>Execution Summary</h2>

<div class="summary-grid">

    <div class="card $StatusCssClass">
        <span class="label">Execution Status</span>
        <span class="status-text">$ExecutionStatus</span>
    </div>

    <div class="card">
        <span class="label">psql Exit Code</span>
        <span class="value">$PsqlExitCode</span>
    </div>

    <div class="card">
        <span class="label">Execution Start</span>
        <span class="value">$($ExecutionStartTime.ToString("yyyy-MM-dd HH:mm:ss.fff zzz"))</span>
    </div>

    <div class="card">
        <span class="label">Execution End</span>
        <span class="value">$($ExecutionEndTime.ToString("yyyy-MM-dd HH:mm:ss.fff zzz"))</span>
    </div>

    <div class="card">
        <span class="label">Readable Duration</span>
        <span class="value">$ReadableDuration</span>
    </div>

    <div class="card">
        <span class="label">Run Timestamp</span>
        <span class="value">$RunTimestamp</span>
    </div>

</div>

<h2>Module Information</h2>

<div class="summary-grid">

    <div class="card">
        <span class="label">Module</span>
        <span class="value">$ModuleTechnicalName</span>
    </div>

    <div class="card">
        <span class="label">Execution Type</span>
        <span class="value">Non-destructive verification</span>
    </div>

    <div class="card">
        <span class="label">Database</span>
        <span class="value">$Database</span>
    </div>

    <div class="card">
        <span class="label">PostgreSQL Server</span>
        <span class="value">${Server}:${Port}</span>
    </div>

    <div class="card">
        <span class="label">Database User</span>
        <span class="value">$DatabaseUser</span>
    </div>

    <div class="card">
        <span class="label">Verification SQL</span>
        <span class="value">$VerificationSqlFileName</span>
    </div>

</div>

<div class="note">
    This report records the non-destructive Module 03 data-quality
    validation of the existing enterprise banking portfolio.

    Module 01 established the PostgreSQL table structure.
    Module 02 verified the 200,000-record portfolio load.

    Module 03 independently validates data completeness, identifier
    uniqueness, financial values, credit-risk parameters, and
    macroeconomic variable ranges.

    Mandatory acceptance criteria are enforced through PostgreSQL
    assertions. Validation failures produce an exception and
    a nonzero PostgreSQL execution exit code.

    This verification does not recreate, truncate, alter, or reload
    the existing portfolio table.
</div>

$(if (-not [string]::IsNullOrWhiteSpace($FailureReason)) {
@"
<h2>Failure Information</h2>
<div class="error-box">$EncodedFailureReason</div>
"@
})

<h2>PostgreSQL Execution Log</h2>

<pre>$EncodedLogText</pre>

<div class="footer">
    Generated automatically from the actual Module 03 verification run.
    Raw log: $LogFileName
</div>

</body>
</html>
"@

        Set-Content `
            -LiteralPath $HtmlPath `
            -Value $HtmlReport `
            -Encoding UTF8

        # -------------------------------------------------------------
        # CONVERT HTML TO PDF
        # -------------------------------------------------------------

        Write-Section "GENERATING PDF EXECUTION REPORT"

        $EdgeExecutable =
            Get-EdgeExecutable

        Write-Host "Microsoft Edge: $EdgeExecutable"

        $EdgeProfilePath =
            Join-Path `
                $TemporaryDirectory `
                "EdgeProfile_$RunTimestamp"

        Convert-HtmlReportToPdf `
            -EdgeExecutable $EdgeExecutable `
            -InputHtmlPath $HtmlPath `
            -OutputPdfPath $PdfPath `
            -EdgeProfilePath $EdgeProfilePath

        Copy-Item `
            -LiteralPath $PdfPath `
            -Destination $LatestPdfPath `
            -Force

        $PdfGenerationStatus = "PASS"

        Write-Host "PDF generated successfully." `
            -ForegroundColor Green
    }
    catch
    {
        $PdfGenerationStatus = "FAIL"
        $PdfFailureReason = $_.Exception.Message
        $RunnerExitCode = 1

        $PdfErrorMessage = @"

------------------------------------------------------------------------------
PDF GENERATION ERROR
------------------------------------------------------------------------------

$PdfFailureReason
"@

        Add-Content `
            -LiteralPath $LogPath `
            -Value $PdfErrorMessage `
            -Encoding UTF8

        Copy-Item `
            -LiteralPath $LogPath `
            -Destination $LatestLogPath `
            -Force

        Write-Host ""
        Write-Host "PDF generation failed." `
            -ForegroundColor Red

        Write-Host $PdfFailureReason `
            -ForegroundColor Red
    }

    # -----------------------------------------------------------------
    # FINAL CONSOLE SUMMARY
    # -----------------------------------------------------------------

    Write-Section "MODULE 03 EVIDENCE SUMMARY"

    if (
        $ExecutionStatus -eq "PASS" -and
        $PdfGenerationStatus -eq "PASS"
    )
    {
        Write-Host "Overall status : PASS" `
            -ForegroundColor Green
    }
    else
    {
        Write-Host "Overall status : FAIL" `
            -ForegroundColor Red
    }

    Write-Host "SQL status     : $ExecutionStatus"
    Write-Host "PDF status     : $PdfGenerationStatus"
    Write-Host "Start time     : $($ExecutionStartTime.ToString('yyyy-MM-dd HH:mm:ss.fff zzz'))"
    Write-Host "End time       : $($ExecutionEndTime.ToString('yyyy-MM-dd HH:mm:ss.fff zzz'))"
    Write-Host "Duration       : $ReadableDuration"
    Write-Host ""
    Write-Host "Raw log        : $LogPath"
    Write-Host "Latest log     : $LatestLogPath"

    if (Test-Path -LiteralPath $PdfPath)
    {
        Write-Host "Results PDF    : $PdfPath"
        Write-Host "Latest PDF     : $LatestPdfPath"
    }

    Write-Host ""
    Write-Host "Screenshot folder:"
    Write-Host $ScreenshotsDirectory
}

exit $RunnerExitCode
