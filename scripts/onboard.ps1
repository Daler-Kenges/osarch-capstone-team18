param(
    [Parameter(Mandatory=$true)]
    [string]$Username,

    [string]$Password = "TengeFlow2026!",
    [string]$LinuxHost = "kenges-team18@192.168.56.20",
    [switch]$LocalOnly
)

$GroupName = "TengeFlow"

if (-not (Get-LocalGroup -Name $GroupName -ErrorAction SilentlyContinue)) {
    New-LocalGroup -Name $GroupName -Description "Tenge Flow Employees" | Out-Null
    Write-Host "[Windows] Created group '$GroupName'."
} else {
    Write-Host "[Windows] Group '$GroupName' already exists - skipping."
}

if (-not (Get-LocalUser -Name $Username -ErrorAction SilentlyContinue)) {
    $SecurePass = ConvertTo-SecureString $Password -AsPlainText -Force
    New-LocalUser -Name $Username -Password $SecurePass -FullName $Username -AccountNeverExpires | Out-Null
    Add-LocalGroupMember -Group "Users" -Member $Username
    Write-Host "[Windows] Created user '$Username'."
} else {
    Write-Host "[Windows] User '$Username' already exists - skipping creation."
}

$isMember = Get-LocalGroupMember -Group $GroupName -ErrorAction SilentlyContinue | Where-Object { $_.Name -like "*\$Username" }
if (-not $isMember) {
    Add-LocalGroupMember -Group $GroupName -Member $Username
    Write-Host "[Windows] Added '$Username' to '$GroupName'."
} else {
    Write-Host "[Windows] '$Username' is already in '$GroupName'."
}

if (-not $LocalOnly) {
    Write-Host "[Windows -> Linux] Triggering onboarding on $LinuxHost..."
    ssh -o StrictHostKeyChecking=accept-new $LinuxHost "/home/kenges-team18/onboard.sh $Username $Password --local-only"
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Remote Linux onboarding failed."
        exit 1
    }
    Write-Host "[Done] Employee '$Username' is onboarded on both Windows and Linux."
}
