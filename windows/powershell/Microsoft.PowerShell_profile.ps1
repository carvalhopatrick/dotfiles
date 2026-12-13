function Start-NotepadPlusPlus {
    param([Parameter(ValueFromRemainingArguments = $true)][string[]]$Args)

    $nppPath = "$env:ProgramFiles\Notepad++\notepad++.exe"
    if (!(Test-Path $nppPath)) {
        $nppPath = "${env:ProgramFiles(x86)}\Notepad++\notepad++.exe"
    }

    Start-Process -FilePath $nppPath -ArgumentList $Args
}

Set-Alias -Name n++ -Value Start-NotepadPlusPlus

Set-Alias -Name venv-activate -Value .\.venv\Scripts\Activate.ps1

function rpi-fast {
    conhost.exe ssh patrick@ppc-rpi -t "tmux new -A -s main"
}

function grep-rn   { param([Parameter(Mandatory)]$p, $d=".") ls $d -r -af -ea 0 | sls -ca $p }
function grep-rni  { param([Parameter(Mandatory)]$p, $d=".") ls $d -r -af -ea 0 | sls $p }
function grep-rnw  { param([Parameter(Mandatory)]$p, $d=".") ls $d -r -af -ea 0 | sls -ca "\b$p\b" }
function grep-rnwi { param([Parameter(Mandatory)]$p, $d=".") ls $d -r -af -ea 0 | sls "\b$p\b" }

