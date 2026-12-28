"""Regenerate module references and inventory after changing source or examples."""
from pathlib import Path
from collections import Counter,defaultdict
import json,re,textwrap

root=Path(__file__).resolve().parents[1]
vault=root/"Vault"
def read(file):
    return file.read_text(encoding="utf-8")
def data(file):
    return json.loads(read(file))
def write(file,text):
    file.parent.mkdir(exist_ok=True,parents=True)
    file.write_text(text.rstrip()+"\n",encoding="utf-8",newline="\n")
def pretty(s):
    return re.sub(r"(?<=[a-z])(?=[A-Z])"," ",s)
def note(file,heading,summary,tags,body,aliases=()):
    fields={"tags":tags,"summary":summary}
    if aliases:fields["aliases"]=list(aliases)
    meta="\n".join(k+": "+json.dumps(v,ensure_ascii=False) for k,v in fields.items())
    write(vault/file,"---\n"+meta+"\n---\n# "+heading+"\n\n"+summary+"\n\n"+body)
def links(names):
    return " · ".join("[["+name+"]]" for name in names)
def fnames(src):
    public=re.findall(r"^\s*function ([\w.]+[.:]\w+)\s*(\([^)]*\))",src,re.M)
    return [fn+signature for fn,signature in public]
def modules():
    groups=defaultdict(list)
    deps={}
    rows={}
    for path in sorted((root/"Systems/Server").glob("*.luau")):
        key=path.stem
        src=read(path)
        head,how=src.splitlines()[:2]
        group,about=head[3:].split(" | ",1)
        spec=read(root/"Systems/Tests"/(key+".spec.luau"))
        assert spec.startswith("-- Pure Luau.") and spec.rstrip().endswith("end")
        example=textwrap.dedent("\n".join(spec.splitlines()[2:-1]))
        deps[key]=sorted(set(re.findall(r"require\(script\.Parent\.(\w+)\)",src)))
        groups[group].append(key)
        rows[key]=(group,about,how[3:],example,fnames(src),src)
    contents=[]
    for group,names in sorted(groups.items()):
        contents.append("## "+group+"\n\n"+"\n".join("- [["+k+"]] — "+rows[k][1] for k in names))
    note("Systems/Server modules.md","Server modules",
        "Choose one authoritative rule at a time. Each module includes a plain Luau test and a list of dependencies.",
        ["server","systems","directory"],
        "Start with [[Installing systems]] and [[Remote validation]]. Run the included specs in a fresh project before connecting remotes or real data stores.\n\n"+"\n\n".join(contents))
    for name,(group,about,how,example,functions,source) in rows.items():
        group_tag=group.lower().replace(" ","-")
        assert set(deps[name]).issubset(set(rows))
        related=[k for k in deps if name in deps[k]]+[k for k in groups[group] if k!=name]
        more=list(dict.fromkeys(related))[:6]
        errors=sorted(set(re.findall(r'return (?:nil|false), "([A-Za-z -]{2,40})"',source)))
        info=[how]
        info+=["**Dependencies**  "+(links(deps[name]) or "Standalone")]
        if functions:
            info+=["## Interface\n\n"+"\n".join("- "+chr(96)+f+chr(96) for f in functions)]
        if errors:
            info+=["## Rejection cases\n\nThe calling service should handle these results before updating the UI or committing state.\n\n"+" · ".join(chr(96)+s+chr(96) for s in errors)]
        info+=["## Executable example\n\nRun this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.\n\n"+chr(96)*3+"luau\nlocal M = require(script.Parent."+name+")\n"+example+"\n"+chr(96)*3]
        info+=["## Related\n\n"+links(["Server modules","Testing game logic"]+more)]
        note("Systems/"+group+"/"+name+".md",name,about,["server",group_tag,"module"],"\n\n".join(info),[pretty(name)] if name!=pretty(name) else [])
    return len(rows)
def collections(rows):
    groups=defaultdict(list)
    for r in rows:
        if r["kind"]=="model":groups[r["group"]].append(r)
    names=[]
    for group,items in groups.items():
        names.append(group+" models")
        maps=[dict(m["facts"]) for m in items]
        title=group+" models"
        summary=items[0]["tags"].removeprefix("Low-poly ")
        if group=="Detailed props":summary="Use a detailed prop for close interaction. Inspect baked normals and roughness under the lighting used in your place."
        elif group=="Soft props":summary="These smooth-shaded props use the same small palettes as the faceted props and retain their mesh silhouettes."
        elif group=="Faceted props":summary="Use the smaller flat-shaded versions of the detailed props for repeated objects. Compare silhouettes from the play camera."
        rows=["| Model | Triangles | Dimensions in studs | Collision |","|---|---:|---|---|"]
        for item,meta in zip(items,maps):
            rows.append("| "+" | ".join([item["name"],meta["Triangles"],meta.get("Width × height × depth","Inspect GLB"),meta.get("Collision","hull")])+" |")
        text="Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.\n\n"+"\n".join(rows)
        text+=fitted(items)
        text+="\n\n## Import\n\nOpen Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.\n\n"+links(["Model collections","Low-poly art direction","Studio import","Performance budgets"])
        note("Art/Collections/"+title+".md",title,summary,["assets","models","collection"],text)
    note("Art/Model collections.md","Model collections","Look up a model by its collection, triangle count and collision hint.",["assets","art","models","directory"],"\n".join("- [["+name+"]]" for name in names)+"\n\n"+links(["Low-poly art direction","Detailed materials","Studio import"]))
def table(header, rows):
    return "\n".join(["| "+" | ".join(str(x).replace("|", " / ") for x in row)+" |" for row in [header,["---"]*len(header),*rows]])
def fmt(x):
    return (f"{x:.3f}".rstrip("0").rstrip(".")) if isinstance(x,float) else str(x)
def point(v):
    return " / ".join(fmt(n) for n in v)
def fitted(items):
    parts=[]
    ranges=[]
    for r in items:
        file=root/r["path"]
        details=next(m for m in data(file.parent/"models.json")["models"] if m["name"]==file.stem)
        for mesh,pos in details.get("pivots",{}).items():
            parts.append([r["name"],mesh,point(pos)])
        for m in details.get("motions",[]):
            unit="degrees" if m["kind"]=="swing" else "studs"
            ranges.append([r["name"],m["name"],m["kind"],point(m["axis"]),f'{fmt(m["min"])} to {fmt(m["max"])} {unit}'])
    if parts:
        extra=""
        if ranges:
            extra="\n\n## Tested travel\n\nUse [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.\n\n"+table(["Model","Piece","Motion","Axis","Limits"],ranges)
        return "\n\n## Moving parts\n\nUse the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].\n\n"+table(["Model","Node","Pivot"],parts)+extra
    if items[0]["group"]=="Landscapes":
        return "\n\n## Layer collision\n\nKeep the upper scenery clear of the playable shore. Test the boundary between the dock and the hillside before using the scene as a route.\n\n"+table(["Node","Collision"],details["collision"].items())
    return ""
designs={
    "sound":("Sound","Sound design"),
    "vfx":("Effect","Visual effects"),
    "cue":("Cue","Timed actions"),
    "animation":("Motion","Rig animation"),
    "terrain":("Terrain","Terrain design"),
    "material":("Material","Detailed materials"),
    "sky":("Sky","Lighting a valley"),
    "texture":("Sprite","Particle textures")
}
def cards(rows):
    recipes=[r for r in rows if r["kind"]!="model"]
    names={Path(r["path"]).relative_to("Assets/Recipes").as_posix().removesuffix(".json"):designs[r["kind"]][0]+" · "+r["name"] for r in recipes}
    cross=defaultdict(list)
    for r in recipes:
        if r["kind"]=="cue":
            c=data(root/r["path"])["spec"]
            for key in ["animation","sound","effect"]:
                src=names[key+"/"+c[key]]
                dst=names["cue/"+Path(r["path"]).stem]
                cross[dst].append(src)
                cross[src].append(dst)
    groups=defaultdict(list)
    for r in recipes:
        kind=r["kind"]
        p=root/r["path"]
        renderer=p.parent.name
        display,guide=designs[kind]
        name=names[renderer+"/"+p.stem]
        groups[display].append(name)
        recipe=data(p)
        s=recipe["spec"]
        file=root/"Assets/Reports"/renderer/p.name
        m=data(file) if file.exists() else {}
        out=[" · ".join("**"+k+"** "+v for k,v in r["facts"])]
        if cross[name]:
            out.append("## Linked actions\n\n"+links(cross[name]))
        if kind=="sound":
            takes=[[i,fmt(t["seconds"]),fmt(t["peakDb"]),fmt(t["rmsDb"]),fmt(t["monoDb"]),fmt(t["onsetMs"]),fmt(t["seamRatio"])] for i,t in enumerate(m["versions"],1)]
            out+=["## Rendered takes\n\n"+table(["Take","Time (s)","Peak (dBFS)","RMS (dBFS)","Mono change (dB)","Onset (ms)","Seam ratio"],takes)]
            layers=[[l.get("wave",""),l.get("material",""),fmt(l.get("start",0)),fmt(l.get("time","")),fmt(l.get("volume",""))] for l in s["layers"]]
            out+=["## Layer timing\n\n"+table(["Source","Material","Start (s)","Duration (s)","Gain"],layers)]
            if m["loop"]:
                out+=["Compare the boundary with the loudest internal transition. Listen to ten repeats and check the zone fade in [[Ambient loops]]."]
            else:
                t=max(m["versions"],key=lambda x:x["onsetMs"])
                out+=[f"The latest measured onset is {t['onsetMs']:.2f} ms after the trigger. Compare it against the action in [[Timed actions]] and audition all takes at gameplay cadence."]
        elif kind=="animation":
            out.append("## Pose review\n\n"+f"Inspect {m['turnJoint']} at the fastest turn. The largest sampled change is {m['maxTurn']:.1f}°. Peak speed occurs near {m['peakTime']:.3f} s. The preview rig reports {m['floorPenetration']:.3f} studs of floor penetration. Check contact again on the target avatar.")
            out.append("## Key times in seconds\n\n"+" · ".join(fmt(k["t"]) for k in s["keys"]))
            if m["markers"]:
                out.append("## Sampled markers\n\n"+table(["Marker","Authored (s)","Frame","Rendered (s)"],[[e["name"],fmt(e["authored"]),e["frame"],fmt(e["time"])] for e in m["markers"]]))
        elif kind=="cue":
            out.append("## Synchronization\n\n"+table(["Event","Frame","Time (s)"],[[e["name"],e["frame"],fmt(e["time"])] for e in m["events"]]))
            out.append(f"The slowest measured audio onset is {m['maxAudioOnsetMs']:.2f} ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.")
        elif kind=="vfx":
            out.append("## Layer timeline\n\n"+table(["Layer","Type","Start (s)","End (s)"],[[e.get("name",""),e["kind"],fmt(e["start"]),fmt(e["end"])] for e in m["timeline"]]))
            out.append(f"Inspect the brightest frame at normal camera distance. White coverage reaches {100*m['whiteFraction']:.2f}% in the preview. The renderer counted {m['emitted']} emitted particles and {m['debris']} debris pieces. Check overlapping copies on the intended device.")
        elif kind=="terrain":
            out.append("## Route check\n\n"+"\n".join("- "+n for n in m["notes"]))
            out.append("## Material samples\n\n"+table(["Material","Samples"],m["materials"].items())+"\n\nSee [[Route testing]].")
        if m.get("review"):out.append("## Review\n\n"+"\n".join("- "+n for n in m["review"]))
        if kind in ("sky","texture","material","terrain","cue"):
            out+=["## Authored settings\n\n"+chr(96)*3+"json\n"+json.dumps(s,ensure_ascii=False,indent=2)+"\n"+chr(96)*3]
        source="Source recipe in the pack is "+chr(96)+r["path"]+chr(96)+"."
        if file.exists():source+=" The matching measurements are in "+chr(96)+file.relative_to(root).as_posix()+chr(96)+"."
        out+=["## Files\n\n"+source,links([guide,display+" recipes","Asset recipes"])]
        note("Recipes/"+display+"/"+name+".md",name,recipe["about"],["assets","recipe",kind],"\n\n".join(out))
    for kind,(display,guide) in designs.items():
        name=display+" recipes"
        note("Recipes/"+name+".md",name,f"Choose from {len(groups[display])} original designs. Each entry points to the editable settings in the pack.",["assets","directory",kind],"\n".join("- [["+n+"]]" for n in groups[display])+"\n\n"+links([guide,"Asset recipes"]))
    note("Recipes/Asset recipes.md","Asset recipes","Review original designs by type, measurements and editable source.",["assets","directory"],"\n".join("- [["+name+" recipes]] · "+str(len(items)) for name,items in sorted(groups.items()))+"\n- [[Model collections]]\n- [[Surface library]]\n\n[[Home]]")
def surfaces(tiles,stamps):
    groups=defaultdict(list)
    for t in tiles:groups[t["family"]].append(t)
    directory=[]
    for family,items in groups.items():
        name=family+" surfaces"
        directory.append(name)
        sample=items[0]
        base=sample["base"]
        maps=", ".join(m["file"] for m in stamps[sample["id"]]["maps"])
        specs=[[t["name"]," ".join("#"+c for c in t["palette"]),str(t["studs"]),str(t["columns"])+" × "+str(t["rows"]),str(t["seed"]),f'{sum(m["bytes"] for m in stamps[t["id"]]["maps"])/1e6:.1f}'] for t in items]
        summary=f"Compare {len(items)} tiling {family.lower()} surfaces for the {base} material. Master files include {maps}."
        body="## Scale and palette\n\nEach swatch uses a repeat width in studs. Grid dimensions give columns by rows. Storage is the total compressed PNG size in decimal megabytes.\n\n"+table(["Surface","Palette","Studs","Grid","Seed","MB"],specs)
        body+="\n\n## Fit\n\nAt the first swatch's repeat size, a grid cell spans about "+fmt(round(sample["studs"]/sample["columns"],2))+" studs across. Test a reduced copy alongside the master at the normal camera distance. Compare highlight width at an angle and check all tile boundaries.\n\n"+links(["Detailed materials","Surface library","Asset recipes"])
        note("Art/Surfaces/"+name+".md",name,summary,["assets","materials","collection"],body)
    note("Art/Surface library.md","Surface library","Choose by surface pattern, then compare palette and repeat size within the family.",["assets","materials","directory"],"\n".join("- [["+name+"]]" for name in directory)+"\n\n"+links(["Detailed materials","Asset recipes","Performance budgets"]))

def main():
    systems=modules()
    rows=data(root/"Assets/catalog.json")
    collections(rows)
    cards(rows)
    assets=Counter(r["kind"] for r in rows)
    tiles=data(root/"Assets/surfaces.json")
    byte_count=0
    map_count=0
    stamps={}
    previous=data(root/"Assets/masters.json") if (root/"Assets/masters.json").exists() else {}
    for t in tiles:
        name=t["id"]
        stamp_path=root/"Library/Materials"/name/"maps.json"
        if stamp_path.is_file():
            stamp=data(stamp_path)
        else:
            stamp=previous[name]
        byte_count+=sum(m["bytes"] for m in stamp["maps"])
        map_count+=len(stamp["maps"])
        stamps[name]=stamp
    put=lambda p,obj:write(p,json.dumps(obj,indent=2,ensure_ascii=False))
    put(root/"Assets/masters.json",stamps)
    surfaces(tiles,stamps)
    notes=[n for n in vault.rglob("*.md") if n.name not in ["SYMPTOMS.md","INDEX.md","INDEX_SLIM.md","LICENSE.md","CHANGELOG.md"] and all(not part.startswith(("_",".")) for part in n.relative_to(vault).parts)]
    manifest=dict(id="crescent-pack",schema=1,version="1.0.1",notes=len(notes),systems=systems,assets=len(rows)+len(tiles),models=assets["model"],materials=len(tiles),maps=map_count,bytes=byte_count,kinds=assets)
    put(root/"pack.json",manifest)
    print(json.dumps(manifest))
if __name__=="__main__":main()
