Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$AppStore = @(
    @{ name = "VS Code"; winget = "Microsoft.VisualStudioCode"; choco = "vscode" },
    @{ name = "PowerShell 7"; winget = "Microsoft.PowerShell"; choco = "powershell-core" },
    @{ name = "Google Chrome"; winget = "Google.Chrome"; choco = "googlechrome" },
    @{ name = "TrafficMonitor"; winget = "zhongyang219.TrafficMonitor"; choco = "trafficmonitor" },
    @{ name = "Preme for Windows"; winget = "Preme.Preme"; choco = "preme" },
    @{ name = "Zen Browser"; winget = "Zen-Team.Zen-Browser"; choco = "zen-browser" },
    @{ name = "Avro Keyboard"; winget = "OmicronLab.Avro"; choco = "avro-keyboard" },
    @{ name = "Visual Studio 2022 Community"; winget = "Microsoft.VisualStudio.2022.Community"; choco = "visualstudio2022community" },
    @{ name = "VS Build Tools 2022"; winget = "Microsoft.VisualStudio.2022.BuildTools"; choco = "visualstudio2022buildtools" },
    @{ name = "Python 3.13"; winget = "Python.Python.3.13"; choco = "python3" },
    @{ name = "Git"; winget = "Git.Git"; choco = "git" },
    @{ name = "GnuWin32 Grep"; winget = "GnuWin32.Grep"; choco = "gnuwin32-grep.install" },
    @{ name = "7-Zip"; winget = "7zip.7zip"; choco = "7zip" },
    @{ name = "AutoHotkey"; winget = "AutoHotkey.AutoHotkey"; choco = "autohotkey" },
    @{ name = "BCUninstaller"; winget = "MarcinSzeniak.BCUninstaller"; choco = "bulk-crap-uninstaller" },
    @{ name = "Beyond Compare"; winget = "ScooterSoftware.BeyondCompare"; choco = "beyondcompare" },
    @{ name = "Bulk Rename Utility"; winget = "TGRMNSoftware.BulkRenameUtility"; choco = "bulkrenameutility" },
    @{ name = "CMake"; winget = "Kitware.CMake"; choco = "cmake" },
    @{ name = "Ditto"; winget = "ScottBrogden.Ditto"; choco = "ditto" },
    @{ name = "Everything"; winget = "voidtools.Everything"; choco = "everything" },
    @{ name = "GitHub CLI"; winget = "GitHub.cli"; choco = "gh" },
    @{ name = "IrfanView"; winget = "IrfanSkiljan.IrfanView"; choco = "irfanview" },
    @{ name = "Java 8 (JRE)"; winget = "Oracle.JavaRuntimeEnvironment.8"; choco = "jre8" },
    @{ name = "Oracle JDK 21"; winget = "Oracle.JDK.21"; choco = "openjdk21" },
    @{ name = "LockHunter"; winget = "CrystalRich.LockHunter"; choco = "lockhunter" },
    @{ name = "Mozilla Firefox"; winget = "Mozilla.Firefox"; choco = "firefox" },
    @{ name = "Notepad++"; winget = "Notepad++.Notepad++"; choco = "notepadplusplus" },
    @{ name = "PotPlayer"; winget = "Daum.PotPlayer"; choco = "potplayer" },
    @{ name = "Proton VPN"; winget = "Proton.ProtonVPN"; choco = "protonvpn" },
    @{ name = "Quick Share"; winget = "Google.QuickShare"; choco = "quickshare" },
    @{ name = "ShareX"; winget = "ShareX.ShareX"; choco = "sharex" },
    @{ name = "TeraCopy"; winget = "CodeSector.TeraCopy"; choco = "teracopy" },
    @{ name = "WizTree"; winget = "AntibodySoftware.WizTree"; choco = "wiztree" },
    @{ name = "KDE Connect"; winget = "KDE.KDEConnect"; choco = "kdeconnect-kde" },
    @{ name = "f.lux"; winget = "flux.flux"; choco = "flux" }
) | Sort-Object name

$form = New-Object System.Windows.Forms.Form
$form.Text = "App Master v11.0 - Cleaner & Finder"
$form.Size = New-Object System.Drawing.Size(1100, 850)
$form.BackColor = "#F0F0F0"

$consoleOut = New-Object System.Windows.Forms.TextBox
$consoleOut.Multiline = $true; $consoleOut.ReadOnly = $true; $consoleOut.ScrollBars = "Vertical"
$consoleOut.Location = New-Object System.Drawing.Point(400, 20); $consoleOut.Size = New-Object System.Drawing.Size(660, 750)
$consoleOut.BackColor = "Black"; $consoleOut.ForeColor = "LimeGreen"
$consoleOut.Font = New-Object System.Drawing.Font("Consolas", 10)
$form.Controls.Add($consoleOut)

function Log-Gui ($text) {
    $consoleOut.AppendText("[$((Get-Date).ToString('HH:mm:ss'))] $text`r`n")
    $consoleOut.SelectionStart = $consoleOut.TextLength; $consoleOut.ScrollToCaret()
    [System.Windows.Forms.Application]::DoEvents()
}

$clb = New-Object System.Windows.Forms.CheckedListBox
$clb.Location = New-Object System.Drawing.Point(20, 60); $clb.Size = New-Object System.Drawing.Size(350, 480)
$clb.CheckOnClick = $true
$form.Controls.Add($clb)

function Update-UI {
    $clb.Items.Clear()
    Log-Gui "Searching hard drive and registry for apps..."
    $inst = winget list --accept-source-agreements | Out-String
    foreach ($a in $AppStore) {
        $status = "[MISSING]"
        # Improved detection: Check winget OR check if the folder exists in Program Files
        $shortName = $a.name.Split(' ')[0]
        $folderExists = Test-Path "C:\Program Files\*$shortName*"
        if ($inst -like "*$($a.winget)*" -or $folderExists) { $status = "[INSTALLED]" }
        $clb.Items.Add("$status $($a.name)")
    }
}

# --- PRIMARY ACTIONS ---
$btnGo = New-Object System.Windows.Forms.Button
$btnGo.Text = "INSTALL SELECTED"; $btnGo.Location = New-Object System.Drawing.Point(20, 550); $btnGo.Size = New-Object System.Drawing.Size(350, 50)
$btnGo.BackColor = "SteelBlue"; $btnGo.ForeColor = "White"
$btnGo.Add_Click({
    for ($i=0; $i -lt $clb.Items.Count; $i++) {
        if ($clb.GetItemChecked($i)) {
            $target = $AppStore[$i]
            Log-Gui ">>> INSTALLING: $($target.name) <<<"
            Start-Process winget -ArgumentList "install --id $($target.winget) --silent --accept-package-agreements --accept-source-agreements" -NoNewWindow -Wait
            if ($LASTEXITCODE -ne 0) {
                Start-Process choco -ArgumentList "install $($target.choco) -y --silent --pre" -NoNewWindow -Wait
            }
        }
    }
    Update-UI
})
$form.Controls.Add($btnGo)

$btnPath = New-Object System.Windows.Forms.Button
$btnPath.Text = "ADD TO PATH"; $btnPath.Location = New-Object System.Drawing.Point(20, 610); $btnPath.Size = New-Object System.Drawing.Size(350, 40)
$btnPath.BackColor = "DarkGreen"; $btnPath.ForeColor = "White"
$btnPath.Add_Click({
    $idx = $clb.SelectedIndex
    if ($idx -ge 0) {
        $target = $AppStore[$idx]
        $search = $target.name.Split(' ')[0]
        $folder = Get-ChildItem -Path "C:\Program Files","C:\Program Files (x86)","$env:LocalAppData\Programs" -Filter "*$search*" -Directory -ErrorAction SilentlyContinue | Select -First 1 -ExpandProperty FullName
        if ($folder) {
            $path = [Environment]::GetEnvironmentVariable("Path", "Machine")
            if ($path -notlike "*$folder*") {
                [Environment]::SetEnvironmentVariable("Path", "$path;$folder", "Machine")
                Log-Gui "SUCCESS: $folder added to System Path."
            } else { Log-Gui "Already in Path." }
        } else { Log-Gui "Could not find folder for $($target.name)." }
    }
})
$form.Controls.Add($btnPath)

$btnClean = New-Object System.Windows.Forms.Button
$btnClean.Text = "CLEAN TEMP & REFRESH"; $btnClean.Location = New-Object System.Drawing.Point(20, 660); $btnClean.Size = New-Object System.Drawing.Size(350, 40)
$btnClean.BackColor = "DarkOrange"; $btnClean.ForeColor = "White"
$btnClean.Add_Click({
    Log-Gui "Cleaning Windows Temp files..."
    Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
    Log-Gui "Refreshing environment variables..."
    Update-UI
})
$form.Controls.Add($btnClean)

$btnFindTraffic = New-Object System.Windows.Forms.Button
$btnFindTraffic.Text = "FIND TRAFFIC MONITOR EXE"; $btnFindTraffic.Location = New-Object System.Drawing.Point(20, 710); $btnFindTraffic.Size = New-Object System.Drawing.Size(350, 40)
$btnFindTraffic.Add_Click({
    $exe = Get-ChildItem -Path "C:\" -Filter "TrafficMonitor.exe" -Recurse -ErrorAction SilentlyContinue | Select -First 1
    if ($exe) { 
        Log-Gui "Found at: $($exe.FullName). Opening folder..."
        explorer.exe /select,$($exe.FullName)
    } else { Log-Gui "TrafficMonitor.exe not found on C: drive." }
})
$form.Controls.Add($btnFindTraffic)

Update-UI
[void]$form.ShowDialog()