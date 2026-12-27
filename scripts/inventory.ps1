param(
    [string]$WinHost   = "Team18@192.168.56.10",
    [string]$LinuxHost = "kenges-team18@192.168.56.20",
    [string]$OutputCsv = "evidence\vm-inventory.csv"
)

$outDir = Split-Path -Parent $OutputCsv
if ($outDir -and -not (Test-Path $outDir)) {
    New-Item -ItemType Directory -Path $outDir -Force | Out-Null
}

# 1. Query Windows VM (CPU, RAM, Disk, OS)
$winCode = '$os = Get-CimInstance Win32_OperatingSystem; $cpu = (Get-CimInstance Win32_Processor | Select-Object -First 1).Name.Trim(); $disk = (Get-CimInstance Win32_LogicalDisk -Filter "DeviceID=''C:''").Size; "$($env:COMPUTERNAME)|$cpu|$([math]::Round($os.TotalVisibleMemorySize / 1MB, 1)) GB|$([math]::Round($disk / 1GB, 1)) GB|$($os.Caption) ($($os.Version))"'
$winB64  = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($winCode))
$w = ((ssh $WinHost "powershell -NoProfile -EncodedCommand $winB64").Trim()) -split '\|'

# 2. Query Ubuntu VM (CPU, RAM, Disk, OS)
$linuxCode = 'HOST=$(hostname); CPU=$(lscpu | awk -F: ''/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}''); [ -z "$CPU" ] && CPU=$(uname -m); RAM=$(awk ''/MemTotal/ {printf "%.1f GB", $2/1024/1024}'' /proc/meminfo); DISK=$(df -BG --output=size / | tail -n1 | tr -dc ''0-9'')" GB"; OS=$(. /etc/os-release && echo "$PRETTY_NAME"); printf "%s|%s|%s|%s|%s\n" "$HOST" "$CPU" "$RAM" "$DISK" "$OS"'
$linuxB64  = [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($linuxCode))
$l = ((ssh $LinuxHost "echo $linuxB64 | base64 -d | bash").Trim()) -split '\|'

# 3. Export both machines into one CSV and display table
@(
    [PSCustomObject]@{ Hostname = $w[0]; CPU = $w[1]; RAM = $w[2]; Disk = $w[3]; OS = $w[4] }
    [PSCustomObject]@{ Hostname = $l[0]; CPU = $l[1]; RAM = $l[2]; Disk = $l[3]; OS = $l[4] }
) | Export-Csv -Path $OutputCsv -Encoding UTF8

Import-Csv $OutputCsv | Format-Table -AutoSize
