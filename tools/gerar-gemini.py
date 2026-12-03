"""Gera gemini/commands/*.toml a partir de commands/*.md (rode depois de mudar um comando)."""
import os, glob
raiz = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
saida = os.path.join(raiz, "gemini", "commands")
os.makedirs(saida, exist_ok=True)
for p in sorted(glob.glob(os.path.join(raiz, "commands", "*.md"))):
    s = open(p, encoding="utf-8").read().replace("\r\n", "\n")
    _, cab, corpo = s.split("---\n", 2)
    desc = cab.split("description:", 1)[1].strip()
    corpo = corpo.strip().replace("~/.claude/skills", "~/.gemini/skills").replace("$ARGUMENTS", "{{args}}")
    nome = os.path.splitext(os.path.basename(p))[0]
    with open(os.path.join(saida, nome + ".toml"), "w", encoding="utf-8", newline="\n") as f:
        f.write('description = "%s"\nprompt = """\n%s\n"""\n' % (desc.replace('"', '\\"'), corpo.replace('"""', '\\"\\"\\"')))
print("ok", len(os.listdir(saida)))
