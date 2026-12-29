"""Build and check local release files. No network, tags or uploads."""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
VERSION = "0.1.0"
DEST = ROOT / "dist" / ("v" + VERSION)
COMPONENTS = {
    "macos": "macos",
    "ghostty": "ghostty",
    "telegram": "telegram",
    "codex": "codex",
    "wallpapers": "assets/wallpapers",
    "chrome-theme": "chrome/themes/aurora-night-glass",
    "chrome-tab": "chrome/aurora-tab",
}


def run(script, *args):
    subprocess.run([sys.executable, script, *args], cwd=ROOT, check=True)


def build(directory):
    tracked = subprocess.check_output(
        ["git", "ls-files", "-z"], cwd=ROOT
    ).decode().split("\0")
    for name, folder in COMPONENTS.items():
        paths = [p for p in tracked if p.startswith(folder + "/")]
        if not paths:
            raise ValueError(f"No tracked files in {folder}")
        paths.append("LICENSE")
        if name.startswith("chrome-"):
            paths.append("chrome/README.md")
        if name == "codex":
            paths.append("assets/screenshots/aurora-codex-theme.png")
        target = directory / f"aurora-{name}-{VERSION}.zip"
        with ZipFile(target, "w", ZIP_DEFLATED) as archive:
            for path in sorted(paths):
                source = ROOT / path
                if source.is_symlink() or not source.is_file():
                    raise ValueError(path)
                if path.endswith("README.md"):
                    # Point optional extras outside this ZIP to the tagged source.
                    guide = source.read_text()
                    base = "https://github.com/MikitaPetukhou/aurora"
                    for folder_name in ("palette/", "telegram/", "chrome/", "assets/wallpapers/"):
                        kind = "blob" if folder_name == "assets/wallpapers/" else "tree"
                        guide = guide.replace(
                            "](../" + folder_name,
                            f"]({base}/{kind}/v{VERSION}/{folder_name}",
                        )
                    guide = guide.replace(
                        f"{base}/tree/v{VERSION}/palette/aurora-night.json",
                        f"{base}/blob/v{VERSION}/palette/aurora-night.json",
                    )
                    archive.writestr(path, guide)
                else:
                    archive.write(source, path)
            archive.writestr("START.txt", (
                f"Aurora {VERSION} / {name}\n\n"
                "Run any commands from the directory containing START.txt.\n"
                + ("Choose a PNG in assets/wallpapers as your desktop picture.\n"
                   if name == "wallpapers" else
                   f"Read {folder.split('/')[0]}/README.md for installation.\n")
                + "Full documentation and optional extras:\n"
                "https://github.com/MikitaPetukhou/aurora\n"
            ))

    package = json.loads((ROOT / "vscode/package.json").read_text())
    shutil.copyfile(ROOT / "vscode/aurora-night.vsix",
                    directory / f"aurora-night-{package['version']}.vsix")
    checksums = []
    for path in sorted(directory.iterdir()):
        with ZipFile(path) as archive:
            bad = archive.testzip()
            if bad:
                raise ValueError(f"Corrupt entry in {path}: {bad}")
        checksums.append(f"{hashlib.sha256(path.read_bytes()).hexdigest()}  {path.name}\n")
    (directory / "SHA256SUMS").write_text("".join(checksums))


if __name__ == "__main__":
    run("palette/generate.py", "--check")
    run("palette/test_generate.py")
    run("vscode/package.py")
    DEST.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=DEST.parent) as temp:
        build(Path(temp))
        for file in Path(temp).iterdir():
            file.replace(DEST / file.name)
    print(DEST)
