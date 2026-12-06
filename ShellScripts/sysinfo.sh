
#!/bin/bash

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo ""
echo "User Name: $USERNAME"
echo "Computer Name: $(hostname)"
echo "Date: $(date)"
echo "Current Directory: $(pwd)"

echo ""
echo "======================================"
echo "CPU INFORMATION"
echo "======================================"

powershell.exe -NoProfile -Command "(Get-CimInstance Win32_Processor).Name"

echo ""
echo "======================================"
echo "MEMORY INFORMATION"
echo "======================================"

powershell.exe -NoProfile -Command '$os = Get-CimInstance Win32_OperatingSystem; Write-Output ("Total Memory: {0:N2} GB" -f ($os.TotalVisibleMemorySize / 1MB)); Write-Output ("Free Memory: {0:N2} GB" -f ($os.FreePhysicalMemory / 1MB))'

echo ""
echo "======================================"
echo "TOP 3 PROCESSES"
echo "======================================"



