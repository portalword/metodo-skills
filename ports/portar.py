"""Instala as skills do metodo-skills no Hermes Agent ou no Codex, adaptando o que muda.
Uso: python portar.py hermes|codex [--destino PASTA] [--testar]
--testar instala numa pasta temporária e confere o resultado (não toca na sua casa).
Só biblioteca padrão."""
import os, re, shutil, sys, tempfile
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
AQUI = Path(__file__).resolve().parent
SKILLS = ["metodo-projeto", "design-sistema", "seguranca"]
TEXTO = {".md", ".py", ".html", ".txt", ".json", ".css", ".js"}


def destino_padrao(plat):
    casa = Path.home()
    if plat == "codex":
        return casa / ".agents" / "skills"
    win = Path(os.environ.get("LOCALAPPDATA", "")) / "hermes"
    if os.name == "nt" and not (casa / ".hermes").exists() and win.exists():
        return win / "skills" / "metodo"
    return casa / ".hermes" / "skills" / "metodo"


def frente(md):
    m = re.match(r"---\n(.*?)\n---\n?(.*)", md.replace("\r\n", "\n"), re.S)
    if not m:
        return {}, md
    campos = dict(re.findall(r"^(\w+):\s*(.*)$", m.group(1), re.M))
    return campos, m.group(2)


def trocar_caminhos(txt, dest):
    d = dest.as_posix()
    return txt.replace("~/.claude/skills/", d + "/").replace("~/.claude/testador/", d + "/metodo-projeto/references/testador-dados/")


def instalar(plat, dest, home_codex):
    dest.mkdir(parents=True, exist_ok=True)
    adapt = (AQUI / plat / "adaptacao.md").read_text(encoding="utf-8")
    for s in SKILLS:
        alvo = dest / s
        if alvo.exists():
            shutil.rmtree(alvo)
        shutil.copytree(RAIZ / "skills" / s, alvo)
        for f in alvo.rglob("*"):
            if f.is_file() and f.suffix in TEXTO:
                f.write_text(trocar_caminhos(f.read_text(encoding="utf-8"), dest), encoding="utf-8")
        sk = alvo / "SKILL.md"
        sk.write_text(sk.read_text(encoding="utf-8").rstrip() + "\n\n" + adapt.replace("{DEST}", dest.as_posix()), encoding="utf-8")

    # Comandos do chat viram skills (Hermes: /nome; Codex: $nome)
    for c in sorted((RAIZ / "commands").glob("*.md")):
        campos, corpo = frente(c.read_text(encoding="utf-8"))
        nome = c.stem
        corpo = trocar_caminhos(corpo, dest).replace("$ARGUMENTS", "<o texto que ele escreveu depois do comando>")
        pasta = dest / "comandos" / nome if plat == "hermes" else dest / ("metodo-" + nome)
        pasta.mkdir(parents=True, exist_ok=True)
        desc = campos.get("description", nome).replace('"', "'")
        nm = nome if plat == "hermes" else "metodo-" + nome
        (pasta / "SKILL.md").write_text(
            f'---\nname: {nm}\ndescription: "Comando /{nome} do metodo-projeto: {desc}. Use só quando ele digitar /{nome} ou ${nm}."\n---\n\n{corpo.strip()}\n',
            encoding="utf-8")

    # Testador
    campos, corpo = frente((RAIZ / "agents" / "testador.md").read_text(encoding="utf-8"))
    corpo = trocar_caminhos(corpo, dest)
    ref = dest / "metodo-projeto" / "references"
    ref.mkdir(exist_ok=True)
    (ref / "testador.md").write_text(corpo.strip() + "\n", encoding="utf-8")
    if plat == "codex":
        ag = home_codex / "agents"
        ag.mkdir(parents=True, exist_ok=True)
        desc = campos.get("description", "").replace('"', "'")
        (ag / "testador.toml").write_text(
            f'name = "testador"\ndescription = "{desc}"\ndeveloper_instructions = """\n{corpo.strip()}\n"""\n',
            encoding="utf-8")


def conferir(dest, plat, home_codex):
    erros = []
    for sk in dest.rglob("SKILL.md"):
        campos, _ = frente(sk.read_text(encoding="utf-8"))
        if not campos.get("name") or not campos.get("description"):
            erros.append(f"sem name/description: {sk}")
        if "~/.claude/skills" in sk.read_text(encoding="utf-8"):
            erros.append(f"caminho do Claude sobrou: {sk}")
    if not (dest / "metodo-projeto" / "kit" / "checklist" / "servidor.py").exists():
        erros.append("servidor.py não copiado")
    if plat == "codex":
        import tomllib
        tomllib.loads((home_codex / "agents" / "testador.toml").read_text(encoding="utf-8"))
    n = len(list(dest.rglob("SKILL.md")))
    return n, erros


def main():
    a = sys.argv[1:]
    if not a or a[0] not in ("hermes", "codex"):
        sys.exit("Uso: python portar.py hermes|codex [--destino PASTA] [--testar]")
    plat = a[0]
    home_codex = Path(os.environ.get("CODEX_HOME", Path.home() / ".codex"))
    if "--testar" in a:
        tmp = Path(tempfile.mkdtemp())
        dest, home_codex = tmp / "skills", tmp / "codex"
    elif "--destino" in a:
        dest = Path(a[a.index("--destino") + 1]).expanduser()
    else:
        dest = destino_padrao(plat)
    instalar(plat, dest, home_codex)
    n, erros = conferir(dest, plat, home_codex)
    print(f"{plat}: {n} skills em {dest}")
    if plat == "codex":
        print(f"Testador: {home_codex / 'agents' / 'testador.toml'}")
    for e in erros:
        print("ERRO:", e)
    if "--testar" in a:
        shutil.rmtree(dest.parent)
    sys.exit(1 if erros else 0)


if __name__ == "__main__":
    main()
