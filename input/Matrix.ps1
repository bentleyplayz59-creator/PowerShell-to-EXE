# MATRIX ACCESS TERMINAL
$ErrorActionPreference = 'SilentlyContinue'
$Host.UI.RawUI.WindowTitle = 'MATRIX // ACCESS TERMINAL'

if (-not ('MatrixKeyboard' -as [type])) {
    Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class MatrixKeyboard {
    [DllImport("user32.dll")]
    private static extern short GetAsyncKeyState(int vKey);
    public static bool IsDown(int vKey) {
        return (GetAsyncKeyState(vKey) & 0x8000) != 0;
    }
}
'@
}

function Write-Banner {
    Clear-Host
    Write-Host ''
    Write-Host '  __  __    _  _____ ____  ___  __' -ForegroundColor Green
    Write-Host ' |  \\/  |  / \\|_   _|  _ \\| \\ \\/ /' -ForegroundColor Green
    Write-Host ' | |\\/| | / _ \\ | | | |_) |  \\  / ' -ForegroundColor Green
    Write-Host ' | |  | |/ ___ \\| | |  _ <  /  \\ ' -ForegroundColor Green
    Write-Host ' |_|  |_/_/   \\_\\_| |_| \\_\\/_/\\_\\' -ForegroundColor Green
    Write-Host ''
    Write-Host '             ACCESS TERMINAL v3.0' -ForegroundColor Cyan
    Write-Host '  ------------------------------------------------' -ForegroundColor DarkGreen
    Write-Host ''
}
function Show-Result([string]$title, [string]$message, [ConsoleColor]$color) {
    Clear-Host
    Write-Banner
    Write-Host "  $title" -ForegroundColor $color
    Write-Host ''
    Write-Host "  $message" -ForegroundColor $color
    Write-Host ''
    Write-Host '  Press any key to continue...' -ForegroundColor DarkGray
    [void][Console]::ReadKey($true)
}
function Invoke-Sequence([string]$name, [string[]]$steps) {
    Clear-Host
    Write-Banner
    Write-Host "  $name" -ForegroundColor Cyan
    Write-Host ''
    foreach ($step in $steps) {
        Write-Host "  [>] $step" -ForegroundColor Green
        Start-Sleep -Milliseconds (Get-Random -Minimum 300 -Maximum 700)
    }
    Write-Host ''
    Write-Host '  COMPLETE' -ForegroundColor Green
    Write-Host ''
    Write-Host '  Press any key to return...' -ForegroundColor DarkGray
    [void][Console]::ReadKey($true)
}
function Show-Menu {
    Write-Banner
    Write-Host '  TERMINAL MENU' -ForegroundColor White
    Write-Host ''
    Write-Host '   [1]  SYSTEM SCAN' -ForegroundColor Green
    Write-Host '   [2]  NETWORK TRACE' -ForegroundColor Green
    Write-Host '   [3]  DECRYPT SEQUENCE' -ForegroundColor Green
    Write-Host '   [4]  ACCESS CONTROL' -ForegroundColor Green
    Write-Host '   [5]  MATRIX RAIN' -ForegroundColor Green
    Write-Host '   [Q]  QUIT' -ForegroundColor Red
    Write-Host ''
    Write-Host '  SHORTCUTS' -ForegroundColor Cyan
    Write-Host '   CTRL  -  ACCESS GRANTED' -ForegroundColor Green
    Write-Host '   SHIFT -  ACCESS DENIED' -ForegroundColor Red
    Write-Host ''
    Write-Host '  Waiting for input...' -ForegroundColor DarkGray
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
function Wait-TerminalInput {
    $ctrlWasDown = $false
    $shiftWasDown = $false
    while ($true) {
        $ctrlDown = [MatrixKeyboard]::IsDown(0x11)
        $shiftDown = [MatrixKeyboard]::IsDown(0x10)
        if ($ctrlDown -and -not $ctrlWasDown) { return 'GRANTED' }
        if ($shiftDown -and -not $shiftWasDown) { return 'DENIED' }
        $ctrlWasDown = $ctrlDown
        $shiftWasDown = $shiftDown
        if ([Console]::KeyAvailable) {
            $pressed = [Console]::ReadKey($true)
            if ($pressed.Key -eq [ConsoleKey]::Q -and $pressed.Modifiers -eq [ConsoleModifiers]::None) { return 'QUIT' }
            if ($pressed.Key -eq [ConsoleKey]::D1 -or $pressed.Key -eq [ConsoleKey]::NumPad1) { return 'SCAN' }
            if ($pressed.Key -eq [ConsoleKey]::D2 -or $pressed.Key -eq [ConsoleKey]::NumPad2) { return 'TRACE' }
            if ($pressed.Key -eq [ConsoleKey]::D3 -or $pressed.Key -eq [ConsoleKey]::NumPad3) { return 'DECRYPT' }
            if ($pressed.Key -eq [ConsoleKey]::D4 -or $pressed.Key -eq [ConsoleKey]::NumPad4) { return 'ACCESS' }
            if ($pressed.Key -eq [ConsoleKey]::D5 -or $pressed.Key -eq [ConsoleKey]::NumPad5) { return 'RAIN' }
        }
        Start-Sleep -Milliseconds 20
    }
}
while ($true) {
    Show-Menu
    $action = Wait-TerminalInput
    switch ($action) {
        'GRANTED' { Show-Result 'ACCESS GRANTED' '[+] AUTHORIZATION ACCEPTED' Green }
        'DENIED'  { Show-Result 'ACCESS DENIED' '[-] AUTHORIZATION REJECTED' Red }
        'SCAN'    { Invoke-Sequence 'SYSTEM SCAN' @('Initializing scan interface...','Indexing system nodes...','Reviewing status matrix...','Scan sequence complete.') }
        'TRACE'   { Invoke-Sequence 'NETWORK TRACE' @('Opening network map...','Resolving route nodes...','Mapping connection path...','Trace sequence complete.') }
        'DECRYPT' { Invoke-Sequence 'DECRYPT SEQUENCE' @('Loading encrypted sequence...','Applying key matrix...','Rebuilding data blocks...','Decryption sequence complete.') }
        'ACCESS'  { Show-Result 'ACCESS CONTROL' 'CTRL = GRANTED
SHIFT = DENIED' Cyan }
        'RAIN'    { Show-MatrixRain }
        'QUIT'    { Clear-Host; Write-Host '  SESSION CLOSED.' -ForegroundColor Green; break }
    }
    if ($action -eq 'QUIT') { break }
}
