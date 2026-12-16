# ==========================================
# Fastfetch - System Information
# ==========================================

if (Get-Command fastfetch -ErrorAction SilentlyContinue) {
    fastfetch

    # cls / clear: limpia la pantalla y vuelve a mostrar el panel
    # (para limpiar sin panel: Clear-Host)
    function Clear-Terminal {
        Clear-Host
        fastfetch
    }
    Set-Alias -Name cls   -Value Clear-Terminal -Force
    Set-Alias -Name clear -Value Clear-Terminal -Force

    # Ctrl+L: hace lo mismo que cls
    Set-PSReadLineKeyHandler -Chord Ctrl+l -Description 'Limpiar y mostrar fastfetch' -ScriptBlock {
        [Microsoft.PowerShell.PSConsoleReadLine]::RevertLine()
        [Microsoft.PowerShell.PSConsoleReadLine]::Insert('cls')
        [Microsoft.PowerShell.PSConsoleReadLine]::AcceptLine()
    }
}


# ==========================================
# Oh My Posh - Prompt
# ==========================================

$ompConfig = "$env:APPDATA\oh-my-posh\clean-detailed.omp.json"

if (Test-Path $ompConfig) {
    oh-my-posh init pwsh --config $ompConfig | Invoke-Expression
}


# ==========================================
# Terminal Icons
# ==========================================

if (Get-Module -ListAvailable -Name Terminal-Icons) {
    Import-Module Terminal-Icons
}


# ==========================================
# PSReadLine - Command Prediction
# ==========================================

Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView

Set-PSReadLineOption -HistoryNoDuplicates
Set-PSReadLineOption -MaximumHistoryCount 10000

Set-PSReadLineOption -ShowToolTips
Set-PSReadLineOption -BellStyle None
