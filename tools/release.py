"""Build deterministic archives from the original pack. Python 3.11+."""
from pathlib import Path
import argparse, hashlib, json, re, zipfile

root = Path(__file__).resolve().parents[1]
dest = root / "build"
dest.mkdir(exist_ok=True)
formats={
    "Assets": {".json",".glb",".png",".webp",".wav"},
    "Systems": {".luau"},
    "Vault": {".md"},
    "Library/Blender": {".blend"},
    "Library/Sounds": {".wav"},
}
private = re.compile(rb"(?i)(?:[A-Z]:[\\/](?:users|projects)[\\/]|/users/[^/\x00]+/|\.env\x00|gh[pousr]_[a-z0-9]{30,}|github_pat_[a-z0-9]{30,}|-----BEGIN [A-Z ]*PRIVATE KEY-----)")
def files(area):
    base=root/area
    files=[]
    for f in base.rglob("*"):
        if f.is_symlink() or not f.resolve().is_relative_to(base.resolve()):
            raise ValueError(f"Unsupported link {f}")
        if not f.is_file() or any(p.startswith(".") for p in f.relative_to(root).parts):
            continue
        if f.suffix not in formats[area]:
            raise ValueError(f"Unexpected file type {f}")
        files.append(f)
    if not files:
        raise ValueError(f"Empty source folder {area}")
    return files

def build(name, paths):
    path=dest/name
    with zipfile.ZipFile(path, "w") as z:
        for f in sorted(paths):
            member=f.relative_to(root).as_posix()
            data=f.read_bytes()
            if f.suffix in {".md", ".luau", ".json"}:
                data=data.replace(b"\r\n", b"\n")
            inspected = data
            if f.suffix==".blend" and not data.startswith(b"BLENDER"):
                # Check inside compressed libraries too. File selectors and
                # texture paths may survive even in a fully packed scene.
                try:
                    from compression import zstd
                except ImportError as e:
                    raise RuntimeError("Use Python 3.14+ when packaging Blender sources") from e
                inspected = zstd.decompress(data)
            if private.search(inspected):
                raise ValueError(f"Review file for private content {member}")
            if f.suffix==".json":
                json.loads(data)
            info=zipfile.ZipInfo(member,(2026,1,1,0,0,0))
            info.create_system=3
            info.external_attr=0o100644<<16
            method=zipfile.ZIP_STORED if f.suffix in {".png",".webp"} else zipfile.ZIP_DEFLATED
            z.writestr(info,data,compress_type=method,compresslevel=6)
    with zipfile.ZipFile(path) as z:
        assert z.testzip() is None
        assert len({n.lower() for n in z.namelist()})==len(paths)
    with path.open("rb") as f:
        checksum=hashlib.file_digest(f,"sha256").hexdigest()
    print(name,len(paths),path.stat().st_size,checksum,flush=True)
    return checksum+"  "+name+"\n"

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sources",action="store_true")
    args=parser.parse_args()
    base=[root/"pack.json",root/"README.md"]
    for area in ["Systems","Vault","Assets"]:
        base.extend(files(area))
    output=build("CrescentPack.zip",base)
    if args.sources:
        output+=build("CrescentSources.zip",files("Library/Blender")+files("Library/Sounds"))
    (dest/"SHA256SUMS.txt").write_text(output,encoding="ascii",newline="\n")

if __name__=="__main__":
    main()
