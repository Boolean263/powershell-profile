# Simple "library" for setting the progress bar of the taskbar icon
# using ConEmu escape sequences, as from
# <https://conemu.github.io/en/AnsiEscapeCodes.html#ConEmu_specific_OSC>
# since Windows Terminal seems to support them.
# This *only* works in Windows Terminal and similar; there's a DLL
# and whatnot for more direct control.

# I chose this name to be analogous to the built-in `Write-Progress`
# but I don't try to replicate anything that does.
function Icon-Progress {
    param(
        [Parameter(Mandatory=$false)]
        [int] $Value = 0,

        [Parameter(Mandatory=$false)]
        [int] $Max = 100,

        [switch] $Reset,
        [switch] $Indeterminate,
        [switch] $Paused,
        [switch] $Err
    )

    [int] $pr = (($Value/$Max) * 100)
    [int] $st = 1
    If ($Reset -or $Value -lt 0) {
        $st = 0
        $pr = 0
    }
    ElseIf ($Indeterminate) {
        $st = 3
    }
    ElseIf ($Paused) {
        $st = 4
    }
    ElseIf ($Err) {
        $st = 2
    }

    If ($pr -gt 0) {
        Write-Host -NoNewline "`e]9;4;$st;$pr`e\"
    }
    Else {
        Write-Host -NoNewline "`e]9;4;$st`e\"
    }
}

Export-ModuleMember -Function Icon-Progress
