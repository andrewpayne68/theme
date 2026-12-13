# Collects the OLED theme's Windhawk mods (compiled files, source and settings) from this PC
# into a zip on the Desktop, so they can be added to the theme repo.
# Made for ARM64 PCs: install the six mods from Windhawk's Explore page first, then run:
#   powershell -ExecutionPolicy Bypass -File .\Collect-WindhawkMods.ps1
# Only reads: it changes nothing on this PC. No admin rights needed.

& {
    $ErrorActionPreference = 'Stop'
    $mods = @(
        'windows-11-taskbar-styler',
        'windows-11-file-explorer-styler',
        'translucent-windows',
        'windows-11-start-menu-styler',
        'windows-11-notification-center-styler',
        'windows-11-settings-styler'
    )
    $modsKey = 'HKLM:\SOFTWARE\Windhawk\Engine\Mods'
    $data = Join-Path $env:ProgramData 'Windhawk'
    $arch = $env:PROCESSOR_ARCHITECTURE
    if ($env:PROCESSOR_ARCHITEW6432) { $arch = $env:PROCESSOR_ARCHITEW6432 }   # PowerShell running emulated

    if (-not (Test-Path $modsKey)) { Write-Warning 'Windhawk has no mods installed on this PC. Install the six mods from Windhawk''s Explore page first.'; return }

    $missing = @($mods | Where-Object { -not (Test-Path (Join-Path $modsKey $_)) })
    if ($missing) {
        Write-Warning "These mods aren't installed yet: $($missing -join ', ')"
        $go = Read-Host 'Collect the others anyway (y/N)'
        if ($go -notmatch '^(y|yes)$') { Write-Host 'Cancelled.'; return }
    }

    $stamp = Get-Date -Format 'yyyyMMdd-HHmm'
    $out = Join-Path ([Environment]::GetFolderPath('Desktop')) "windhawk-mods-$($arch.ToLower())-$stamp"
    New-Item -ItemType Directory -Force $out | Out-Null
    Write-Host "Collecting into $out ..."

    $info = [System.Collections.Generic.List[string]]::new()
    $info.Add("PC architecture: $arch")
    $os = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
    $info.Add("Windows: $($os.ProductName) $($os.DisplayVersion), build $($os.CurrentBuild).$($os.UBR)")
    $wh = Get-Item "$env:ProgramFiles\Windhawk\windhawk.exe" -ErrorAction SilentlyContinue
    $info.Add("Windhawk: $(if ($wh) { $wh.VersionInfo.ProductVersion } else { 'not found in Program Files' })")
    $info.Add("Mod folders on this PC: $((Get-ChildItem (Join-Path $data 'Engine\Mods') -Directory | ForEach-Object Name) -join ', ')")
    $info.Add('')

    foreach ($id in $mods) {
        $key = Join-Path $modsKey $id
        if (-not (Test-Path $key)) { $info.Add("$id : not installed"); continue }
        $p = Get-ItemProperty $key
        $lib = $p.LibraryFileName
        $found = @()
        foreach ($dir in Get-ChildItem (Join-Path $data 'Engine\Mods') -Directory) {
            $dll = Join-Path $dir.FullName $lib
            if ($lib -and (Test-Path $dll)) {
                $dst = Join-Path $out "Mods\$($dir.Name)"
                New-Item -ItemType Directory -Force $dst | Out-Null
                Copy-Item $dll $dst
                $found += $dir.Name
            }
        }
        $cpp = Join-Path $data "ModsSource\$id.wh.cpp"
        if (Test-Path $cpp) {
            New-Item -ItemType Directory -Force (Join-Path $out 'ModsSource') | Out-Null
            Copy-Item $cpp (Join-Path $out 'ModsSource')
        }
        $info.Add("$id : version $($p.Version), file $lib, in folders [$($found -join ', ')], Architecture='$($p.Architecture)', Disabled=$($p.Disabled)")
    }

    # The shim the mods load alongside (copied from every folder that has it)
    foreach ($dir in Get-ChildItem (Join-Path $data 'Engine\Mods') -Directory) {
        $shim = Join-Path $dir.FullName 'windhawk-mod-shim.dll'
        if (Test-Path $shim) {
            $dst = Join-Path $out "Mods\$($dir.Name)"
            New-Item -ItemType Directory -Force $dst | Out-Null
            Copy-Item $shim $dst
        }
    }

    # All mod settings, exactly as Windhawk stores them
    $reg = Start-Process reg.exe -ArgumentList 'export', 'HKLM\SOFTWARE\Windhawk\Engine\Mods', "`"$(Join-Path $out 'windhawk-mods.reg')`"", '/y' -Wait -PassThru -WindowStyle Hidden
    if ($reg.ExitCode -ne 0) { $info.Add('Settings export FAILED') }

    $info | Set-Content (Join-Path $out 'info.txt') -Encoding UTF8
    Compress-Archive -Path (Join-Path $out '*') -DestinationPath "$out.zip" -Force

    Write-Host ''
    $info | ForEach-Object { Write-Host $_ }
    Write-Host ''
    Write-Host "Done. Copy this file back to your main PC:  $out.zip" -ForegroundColor Green
}
