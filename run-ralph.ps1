$gitBashPath = "C:\Program Files\Git\bin"

if (-not (Test-Path (Join-Path $gitBashPath "bash.exe"))) {
  Write-Error "Git Bash was not found at '$gitBashPath'. Install Git for Windows or update run-ralph.ps1."
  exit 1
}

# Prefer Git Bash over the WSL launcher that currently resolves first on this machine.
$env:Path = "$gitBashPath;$env:Path"

& bmalph run --driver claude-code @args
exit $LASTEXITCODE
