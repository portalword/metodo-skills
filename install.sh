#!/usr/bin/env sh
# metodo-skills installer (macOS / Linux)
# Usage:  sh install.sh [claude|gemini|agents|all] [--no-third-party]
#   claude = Claude Code (~/.claude) · gemini = Gemini CLI (~/.gemini) · agents = DeepSeek Harness, Codex and others (~/.agents)
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
H=claude
for a in "$@"; do case "$a" in --no-third-party) SKIP=1;; claude|gemini|agents|all) H="$a";; esac; done
[ "$H" = all ] && H="claude gemini agents"

for h in $H; do
  BASE="$HOME/.$h"
  mkdir -p "$BASE/skills"
  echo "[$h] skills -> $BASE/skills"
  cp -R "$HERE/skills/metodo-projeto" "$HERE/skills/design-sistema" "$HERE/skills/seguranca" "$BASE/skills/"
  case "$h" in
    claude)
      mkdir -p "$BASE/commands" "$BASE/agents"
      for f in "$HERE"/commands/*.md; do sed "s#~/\.claude/skills#$BASE/skills#g" "$f" > "$BASE/commands/$(basename "$f")"; done
      cp "$HERE"/agents/*.md "$BASE/agents/"
      echo "[$h] commands + testador agent installed";;
    gemini)
      mkdir -p "$BASE/commands"
      for f in "$HERE"/gemini/commands/*.toml; do sed "s#~/\.gemini/skills#$BASE/skills#g" "$f" > "$BASE/commands/$(basename "$f")"; done
      echo "[$h] /commands installed (Gemini CLI)";;
    *) echo "[$h] no command files: the skill itself answers /checklist, /goal-passos, /contrato...";;
  esac
done

[ -n "$SKIP" ] && { echo "Done (third-party skills skipped)."; exit 0; }

# Third-party skills are NOT bundled (their licenses). They are downloaded from their official sources.
echo ""
echo "Third-party skills (downloaded from their official sources):"
echo "  design-taste-frontend  https://github.com/Leonxlnx/taste-skill"
echo "  interface-design       https://github.com/Dammyjay93/interface-design"
echo "  lgpd-skills            https://github.com/goul4rt/lgpd-skills"
echo "  transitions-dev/polish https://transitions.dev  (manual download, see their terms)"
printf "Download them now? (y/n) "; read OK
case "$OK" in y*|Y*|s*|S*) ;; *) echo "Skipped. The skills still work without them."; exit 0;; esac
command -v npx >/dev/null 2>&1 || { echo "npx (Node.js) not found. Install Node.js, or install them manually from the links above."; exit 0; }
npx skills add https://github.com/Leonxlnx/taste-skill --skill design-taste-frontend
npx skills add https://github.com/Dammyjay93/interface-design --skill interface-design
npx skills add goul4rt/lgpd-skills
echo ""
echo "Done. transitions-dev / transitions-polish: get them at https://transitions.dev"
