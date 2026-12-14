# `git-syspec` Starter Template ("Try It Now")

Experience your first **`SPEC_DRIFT` -> `ALIGNED`** loop in under 2 minutes — directly in **GitHub Codespaces** or after clicking **Use this template**.

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/andreac998/git-syspec-starter?quickstart=1)

## 2-Minute Guided Exercise (4 Steps)

1. **Launch the didactic `SPEC_DRIFT` sandbox** *(in Codespaces, `git-syspec` is preinstalled and SHA-256 verified automatically)*:
   - Linux / macOS / Codespaces:
     ```bash
     bash scripts/start-exercise.sh
     cd demo-exercise
     ```
   - Windows PowerShell:
     ```powershell
     .\scripts\start-exercise.ps1
     Set-Location demo-exercise
     ```

2. **Inspect the specification drift:**
   ```bash
   git syspec drift --fail-on-drift        # exits 2 (SPEC_DRIFT)
   git syspec diff --spec specs/greeting.md
   ```

3. **Update the code and commit code first:**
   ```bash
   echo "Hello, git-syspec!" > greeting.txt
   git add greeting.txt
   git commit -m "feat: update greeting to Hello, git-syspec!"
   ```

4. **Mark the specification aligned and commit `.syspec.json` separately:**
   ```bash
   git syspec mark --spec specs/greeting.md --commit HEAD --files-mode merge --stage
   git commit -m "chore(syspec): align greeting spec"
   git syspec drift --fail-on-drift        # exits 0 (ALIGNED!)
   ```

## What Is Included in This Template

- **Codespaces ready:** [`.devcontainer/devcontainer.json`](.devcontainer/devcontainer.json) automatically downloads and verifies `git-syspec` against `SHA256SUMS`.
- **Multi-agent instructions:** pre-configured with `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md`, and `.cursor/rules/git-syspec.mdc`.
- **CI Drift Gate:** [`.github/workflows/ci.yml`](.github/workflows/ci.yml) runs [`andreac998/git-syspec-action@v1`](https://github.com/andreac998/git-syspec-action) on every push and PR.
- **Real `1:N` dogfooding:** this repository tracks [`specs/15-v07-examples-starter-templates.md`](https://github.com/andreac998/Git-SySpec-specs/blob/main/specs/15-v07-examples-starter-templates.md) in `.syspec.json`.

## License

MIT License — `Copyright (c) 2026 Andrea Cozzolino`. See [LICENSE](LICENSE).
