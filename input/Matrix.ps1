# MATRIX ACCESS TERMINAL
# Fictional terminal simulator. All scans and access results are visual effects only.

$ErrorActionPreference = 'SilentlyContinue'
$Host.UI.RawUI.WindowTitle = 'MATRIX // ACCESS TERMINAL'
$green = 'Green'
$cyan = 'Cyan'
$red = 'Red'
$gray = 'DarkGray'
$white = 'White'

function Write-Banner {
    Clear-Host
    Write-Host ''
    Write-Host '  __  __    _  _____ ____  ___  __' -ForegroundColor Green
    Write-Host ' |  \/  |  / \|_   _|  _ \| \ \/ /' -ForegroundColor Green
    Write-Host ' | |\/| | / _ \ | | | |_) |  \  / ' -ForegroundColor Green
    Write-Host ' | |  | |/ ___ \| | |  _ <  /  \ ' -ForegroundColor Green
    Write-Host ' |_|  |_/_/   \_\_| |_| \_\/_/\_\' -ForegroundColor Green
    Write-Host ''
    Write-Host '             ACCESS TERMINAL v2.0' -ForegroundColor Cyan
    Write-Host '  SIMULATION MODE  //  NO SYSTEM CHANGES' -ForegroundColor DarkGray
    Write-Host '  ------------------------------------------------' -ForegroundColor DarkGreen
    Write-Host ''
}

function Show-Result([string]$title, [string]$message, [ConsoleColor]$color) {
    Clear-Host
    Write-Banner
    Write-Host "  $title" -ForegroundColor Cyan
    Write-Host ''
    Write-Host "  $message" -ForegroundColor $color
    Write-Host ''
    Write-Host '  Press any key to return to the main menu...' -ForegroundColor DarkGray
    [void][Console]::ReadKey($true)
}

function Invoke-Simulation([string]$name, [string[]]$steps) {
    Clear-Host
    Write-Banner
    Write-Host "  $name" -ForegroundColor Cyan
    Write-Host ''
    foreach ($step in $steps) {
        Write-Host "  [*] $step" -ForegroundColor Green
        Start-Sleep -Milliseconds (Get-Random -Minimum 350 -Maximum 800)
    }
    Write-Host ''
    Write-Host '  SIMULATION COMPLETE - no real system activity occurred.' -ForegroundColor Yellow
    Write-Host ''
    Write-Host '  Press any key to return...' -ForegroundColor DarkGray
    [void][Console]::ReadKey($true)
}

function Show-Menu {
    Write-Banner
    Write-Host '  MAIN MENU' -ForegroundColor White
    Write-Host ''
    Write-Host '   [1]  SYSTEM SCAN       ' -NoNewline -ForegroundColor Green
    Write-Host 'Simulated device scan' -ForegroundColor DarkGray
    Write-Host '   [2]  NETWORK TRACE     ' -NoNewline -ForegroundColor Green
    Write-Host 'Fictional network activity' -ForegroundColor DarkGray
    Write-Host '   [3]  DECRYPT FILE      ' -NoNewline -ForegroundColor Green
    Write-Host 'Animated decryption demo' -ForegroundColor DarkGray
    Write-Host '   [4]  ACCESS CONTROL    ' -NoNewline -ForegroundColor Green
    Write-Host 'Show access status screen' -ForegroundColor DarkGray
    Write-Host '   [5]  MATRIX RAIN       ' -NoNewline -ForegroundColor Green
    Write-Host 'Animated character stream' -ForegroundColor DarkGray
    Write-Host '   [Q]  QUIT' -ForegroundColor Red
    Write-Host ''
    Write-Host '  KEYBOARD SHORTCUTS' -ForegroundColor Cyan
    Write-Host '   CTRL  =  ACCESS GRANTED' -ForegroundColor Green
    Write-Host '   SHIFT =  ACCESS DENIED' -ForegroundColor Red
    Write-Host ''
    Write-Host '  Select an option or use a shortcut...' -ForegroundColor DarkGray
}

function Show-MatrixRain {
    Clear-Host
    Write-Banner
    Write-Host '  MATRIX RAIN // PRESS ANY KEY TO STOP' -ForegroundColor Cyan
    $width = [Math]::Max(20, [Console]::WindowWidth - 1)
    $height = [Math]::Max(8, [Console]::WindowHeight - 2)
    $columns = @(for ($i = 0; $i -lt $width; $i++) { Get-Random -Minimum 0 -Maximum $height })
    $chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789#$%&*'
    while (-not [Console]::KeyAvailable) {
        for ($x = 0; $x -lt $width; $x++) {
            $y = $columns[$x]
            if ($y -ge 2 -and $y -lt $height) {
                try {
                    [Console]::SetCursorPosition($x, $y)
                    [Console]::ForegroundColor = [ConsoleColor]::Green
                    [Console]::Write($chars[(Get-Random -Maximum $chars.Length)])
                } catch { }
            }
            $columns[$x]++
            if ($columns[$x] -ge $height) { $columns[$x] = 2 }
        }
        Start-Sleep -Milliseconds 35
    }
    [void][Console]::ReadKey($true)
}

while ($true) {
    Show-Menu
    $key = [Console]::ReadKey($true)
    $mods = $key.Modifiers

    if (($mods -band [ConsoleModifiers]::Control) -ne 0) {
        Show-Result 'ACCESS GRANTED' '[+] AUTHORIZATION ACCEPTED // DEMO OVERRIDE' Green
        continue
    }
    if (($mods -band [ConsoleModifiers]::Shift) -ne 0) {
        Show-Result 'ACCESS DENIED' '[-] AUTHORIZATION REJECTED // DEMO RESPONSE' Red
        continue
    }

    switch ($key.Key) {
        ([ConsoleKey]::D1) {
            Invoke-Simulation 'SYSTEM SCAN' @(
                'Initializing virtual scan engine...',
                'Checking fictional system nodes...',
                'Reviewing simulated device status...',
                'No real files or settings were accessed.'
            )
        }
        ([ConsoleKey]::NumPad1) {
            Invoke-Simulation 'SYSTEM SCAN' @('Initializing virtual scan engine...','Checking fictional system nodes...','Reviewing simulated device status...','No real files or settings were accessed.')
        }
        ([ConsoleKey]::D2) {
            Invoke-Simulation 'NETWORK TRACE' @(
                'Opening imaginary network map...',
                'Resolving example-node.local...',
                'Tracing simulated route...',
                'Trace complete. No network traffic was sent.'
            )
        }
        ([ConsoleKey]::NumPad2) {
            Invoke-Simulation 'NETWORK TRACE' @('Opening imaginary network map...','Resolving example-node.local...','Tracing simulated route...','Trace complete. No network traffic was sent.')
        }
        ([ConsoleKey]::D3) {
            Invoke-Simulation 'DECRYPTION DEMO' @(
                'Loading sample ciphertext...',
                'Applying fictional key sequence...',
                'Reconstructing demo payload...',
                'Demo complete. No user files were read or changed.'
            )
        }
        ([ConsoleKey]::NumPad3) {
            Invoke-Simulation 'DECRYPTION DEMO' @('Loading sample ciphertext...','Applying fictional key sequence...','Reconstructing demo payload...','Demo complete. No user files were read or changed.')
        }
        ([ConsoleKey]::D4) { Show-Result 'ACCESS CONTROL' 'Use CTRL for the green granted screen or SHIFT for the red denied screen.' Cyan }
        ([ConsoleKey]::NumPad4) { Show-Result 'ACCESS CONTROL' 'Use CTRL for the green granted screen or SHIFT for the red denied screen.' Cyan }
        ([ConsoleKey]::D5) { Show-MatrixRain }
        ([ConsoleKey]::NumPad5) { Show-MatrixRain }
        ([ConsoleKey]::Q) { Clear-Host; Write-Host '  SESSION CLOSED. Thanks for using MATRIX.' -ForegroundColor Green; break }
        default { }
    }

    if ($key.Key -eq [ConsoleKey]::Q) { break }
}
