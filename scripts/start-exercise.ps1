param(
  [string]$ExerciseDir = ".\demo-exercise"
)
$ErrorActionPreference = "Stop"

if (Test-Path $ExerciseDir) { Remove-Item -Recurse -Force $ExerciseDir }
New-Item -ItemType Directory -Force $ExerciseDir | Out-Null

git -C $ExerciseDir init -q
git -C $ExerciseDir symbolic-ref HEAD refs/heads/main
git -C $ExerciseDir config user.name "Starter Learner"
git -C $ExerciseDir config user.email "learner@example.com"

Set-Content -Path (Join-Path $ExerciseDir "greeting.txt") -Value "Hello, World!"
git -C $ExerciseDir add greeting.txt
git -C $ExerciseDir commit -qm "feat: initial greeting implementation"

Push-Location $ExerciseDir
try {
  git syspec init --mode embedded --embedded-dir .specs --specs "specs/**/*.md" --json | Out-Null
  New-Item -ItemType Directory -Force ".specs\specs" | Out-Null
  Set-Content -Path ".specs\specs\greeting.md" -Value "# Greeting Specification`n`nOutput exact text: ``Hello, World!``"
  git -C .specs config user.name "Spec Author"
  git -C .specs config user.email "specs@example.com"
  git -C .specs add specs/greeting.md
  git -C .specs commit -qm "docs: initial greeting spec"

  git syspec mark --spec specs/greeting.md --commit HEAD --stage --json | Out-Null
  git commit -qm "chore(syspec): mark greeting v1 aligned"

  # Introduce didactic SPEC_DRIFT
  Set-Content -Path ".specs\specs\greeting.md" -Value "# Greeting Specification`n`nOutput exact text: ``Hello, git-syspec!``"
  git -C .specs add specs/greeting.md
  git -C .specs commit -qm "docs: update greeting to Hello, git-syspec!"
} finally {
  Pop-Location
}

Write-Host ""
Write-Host "Didactic SPEC_DRIFT exercise ready in: $ExerciseDir"
Write-Host "Next steps:"
Write-Host "  cd $ExerciseDir"
Write-Host "  git syspec drift --fail-on-drift"
Write-Host "  git syspec diff --spec specs/greeting.md"
