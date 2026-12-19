"""Smoke test in an isolated home. Never touch the real skills directory."""
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

repo = Path(__file__).resolve().parents[1]
with TemporaryDirectory() as tmp:
    home = Path(tmp) / "temporary home"
    env = {"HOME": str(home), "PATH": "/usr/bin:/bin"}
    install = ["sh", str(repo / "install.sh")]
    subprocess.run(install, env=env, check=True)
    target = home / ".agents/skills/codex-session-triage"
    subprocess.run(["diff", "-r", repo / "skills" / target.name, target], check=True)
    custom = target / "SKILL.md"
    custom.write_text("custom")
    assert subprocess.run(install, env=env, capture_output=True).returncode != 0
    assert custom.read_text() == "custom"
    assert not (home / ".codex").exists()
    print("OK")
