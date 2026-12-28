"""Verify an expanded Crescent Pack against each material's manifest."""
import sys, pathlib, hashlib, json, struct

def verify(root):
    figures = dict(recipes=0, files=0, bytes=0)
    recipes = json.loads(pathlib.Path("Assets/surfaces.json").read_text())
    masters = json.loads(pathlib.Path("Assets/masters.json").read_text(encoding="utf-8"))
    hashes = set()
    ids = {r["id"] for r in recipes}
    assert len(ids)==len(recipes)
    for i, slug in enumerate(sorted(ids)):
        folder = root/"Materials"/slug
        row = json.loads((folder/"maps.json").read_text())
        assert {"Color.png","NormalGL.png","Roughness.png"}.issubset({m["file"] for m in row["maps"]})
        assert row == masters[slug], f"Recipe or map hashes differ for {slug}"
        assert row["size"] == 4096
        for m in row["maps"]:
            assert m["file"] in {"Color.png","NormalGL.png","Metalness.png","Roughness.png","Metallic.png"}
            file = folder/m["file"]
            assert file.stat().st_size == m["bytes"], file
            with file.open("rb") as f:
                hdr = f.read(24)
                assert hdr[:8]==b"\x89PNG\r\n\x1a\n" and struct.unpack(">II",hdr[16:])==(4096,4096), file
                f.seek(0)
                digest = hashlib.file_digest(f,"sha256").hexdigest()
            assert digest == m["sha256"], file
            hashes.add(digest)
            figures["files"] += 1
            figures["bytes"] += m["bytes"]
        figures["recipes"] += 1
        if (i+1)%50==0: print("Verified",i+1,flush=True)
    figures["uniqueMaps"]=len(hashes)
    print(json.dumps(figures,indent=2))
    return figures

if __name__=="__main__":
    verify(pathlib.Path(sys.argv[1] if len(sys.argv)>1 else "Library"))
