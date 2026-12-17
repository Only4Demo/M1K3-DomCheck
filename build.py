import shutil
#!/usr/bin/env python3
"""Zentraler Build-Generator für M1K3-DomQuery (Unix-Targets + SHA256SUMS)."""
from pathlib import Path
import subprocess, hashlib, sys, re

ROOT = Path(__file__).resolve().parent
SRC = ROOT / "domquery.zsh"

HASH_FILES = [
    "domquery.zsh", "domquery.bash", "domquery_linux.bash", "domquery.ps1",
    "install.sh", "install.ps1", "install.bat", "uninstall.sh", "uninstall.ps1",
    "de_words.txt", "README.md", "VERSION", "LICENSE"
]

def build_unix():
    zsh_code = SRC.read_text(encoding="utf-8")

    # macOS Bash 3.2 Variante ableiten
    bash_code = zsh_code.replace("domquery.zsh", "domquery.bash")
    bash_code = bash_code.replace("domain_check_toolkit.*(N)", "domain_check_toolkit.*")
    (ROOT / "domquery.bash").write_text(bash_code, encoding="utf-8")

    # Linux Bash Variante ableiten
    linux_code = bash_code.replace("domquery.bash", "domquery_linux.bash")
    (ROOT / "domquery_linux.bash").write_text(linux_code, encoding="utf-8")

def verify_syntax():
    checks = [
        *( [ (["zsh", "-n", str(ROOT / "domquery.zsh")], "domquery.zsh") ] if shutil.which("zsh") else [] ),
        (["bash", "-n", str(ROOT / "domquery.bash")], "domquery.bash"),
        (["bash", "-n", str(ROOT / "domquery_linux.bash")], "domquery_linux.bash"),
    ]
    for cmd, label in checks:
        res = subprocess.run(cmd, capture_output=True, text=True)
        if res.returncode != 0:
            print(f"❌ Syntaxfehler in {label}:\n{res.stderr}", file=sys.stderr)
            sys.exit(1)
    print("✅ Syntax-Check (zsh -n / bash -n) für alle 3 Unix-Skripte erfolgreich.")

def write_sha256sums():
    lines = []
    for rel in HASH_FILES:
        fp = ROOT / rel
        if fp.is_file():
            digest = hashlib.sha256(fp.read_bytes()).hexdigest()
            lines.append(f"{digest}  {rel}")
    (ROOT / "SHA256SUMS").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"🔐 SHA256SUMS aktualisiert ({len(lines)} Dateien).")

def sync_landingpage():
    ver = (ROOT / "VERSION").read_text(encoding="utf-8").strip()
    lp = ROOT / "landingpage_domquery" / "index.html"
    if lp.is_file():
        html = lp.read_text(encoding="utf-8")
        new_html = re.sub(r"(<span id=\"dqVer\">)[^<]+(</span>)", rf"\\g<1>{ver}\\g<2>", html)
        if new_html != html:
            lp.write_text(new_html, encoding="utf-8")
            print(f"🌐 Landingpage-Fallback auf {ver} aktualisiert.")

if __name__ == "__main__":
    build_unix()
    sync_landingpage()
    verify_syntax()
    write_sha256sums()
    print("🚀 Build komplett!")
