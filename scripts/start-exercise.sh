#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="${1:-./demo-exercise}"
rm -rf "$EXERCISE_DIR"
mkdir -p "$EXERCISE_DIR"

git -C "$EXERCISE_DIR" init -q
git -C "$EXERCISE_DIR" symbolic-ref HEAD refs/heads/main
git -C "$EXERCISE_DIR" config user.name "Starter Learner"
git -C "$EXERCISE_DIR" config user.email "learner@example.com"

cat > "$EXERCISE_DIR/greeting.txt" <<'EOF'
Hello, World!
EOF
git -C "$EXERCISE_DIR" add greeting.txt
git -C "$EXERCISE_DIR" commit -qm "feat: initial greeting implementation"

(cd "$EXERCISE_DIR" && git syspec init --mode embedded --embedded-dir .specs --specs "specs/**/*.md" --json >/dev/null)

mkdir -p "$EXERCISE_DIR/.specs/specs"
cat > "$EXERCISE_DIR/.specs/specs/greeting.md" <<'EOF'
# Greeting Specification

Output exact text: `Hello, World!`
EOF
git -C "$EXERCISE_DIR/.specs" config user.name "Spec Author"
git -C "$EXERCISE_DIR/.specs" config user.email "specs@example.com"
git -C "$EXERCISE_DIR/.specs" add specs/greeting.md
git -C "$EXERCISE_DIR/.specs" commit -qm "docs: initial greeting spec"

(cd "$EXERCISE_DIR" && git syspec mark --spec specs/greeting.md --commit HEAD --stage --json >/dev/null)
git -C "$EXERCISE_DIR" commit -qm "chore(syspec): mark greeting v1 aligned"

# Introduce didactic SPEC_DRIFT!
cat > "$EXERCISE_DIR/.specs/specs/greeting.md" <<'EOF'
# Greeting Specification

Output exact text: `Hello, git-syspec!`
EOF
git -C "$EXERCISE_DIR/.specs" add specs/greeting.md
git -C "$EXERCISE_DIR/.specs" commit -qm "docs: update greeting to Hello, git-syspec!"

echo ""
echo "Didactic SPEC_DRIFT exercise ready in: $EXERCISE_DIR"
echo "Next steps:"
echo "  cd $EXERCISE_DIR"
echo "  git syspec drift --fail-on-drift"
echo "  git syspec diff --spec specs/greeting.md"
