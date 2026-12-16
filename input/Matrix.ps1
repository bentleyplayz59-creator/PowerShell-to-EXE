$Host.UI.RawUI.WindowTitle = 'THE MATRIX'

$width = [Console]::WindowWidth
$height = [Console]::WindowHeight
if ($width -lt 2 -or $height -lt 2) {
    Write-Host 'Please run this demo in a regular PowerShell console.' -ForegroundColor Yellow
    return
}

$columns = @(
    for ($i = 0; $i -lt $width; $i++) {
        Get-Random -Minimum 0 -Maximum $height
    }
)
$characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789#$%&*'

while ($true) {
    for ($x = 0; $x -lt $width; $x++) {
        $y = $columns[$x]
        if ($y -ge 0 -and $y -lt $height) {
            try {
                [Console]::SetCursorPosition($x, $y)
                [Console]::ForegroundColor = [ConsoleColor]::Green
                [Console]::Write($characters[(Get-Random -Maximum $characters.Length)])
            }
            catch {
                # Ignore a resize race and continue on the next frame.
            }
        }

        $columns[$x]++
        if ($columns[$x] -ge $height) {
            $columns[$x] = 0
        }
    }
    Start-Sleep -Milliseconds 45
}
