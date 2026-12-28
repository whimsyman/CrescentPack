"""Regenerate the reviewed set of material specifications from the art tables."""
import hashlib, json
from pathlib import Path
# Shadow, body and edge pigments, grouped by the substrate.
paints = {
"earth": """Kiln 552b29 b45136 e69360
Cinnamon 4d281f 975538 d59562
Umber 362322 825347 bc8466
Sandstone 84634a d6ae79 f3d7a3
Oxide 4a2025 803337 d16a52
Ivory 918477 d5cbb7 fbf0d5
Graphite 181d26 394251 646e83
Porcelain 788b9e b6c7d6 efefec
Salt 70717e a39991 e1d3bb
Amber 683918 d38631 f8c875""",
"rock": """Basalt 171623 353748 686f83
River 384043 727e81 b6bbb5
Rust 50382e 995a39 d59463
Beach 886e4d d4ac73 f6d695
Tundra 475761 8296a2 d5e5e8
Rose 622f41 b87876 edb99a
Moss 334437 727956 aeaa71
Violet 332b46 605579 a28bb8
Chalk 958b77 d7c5a7 f9f1d4
Obsidian 151623 30273b 6a4b69""",
"wood": """Walnut 241712 5e3322 9c6242
Birch 927459 d9b789 f8e1af
Drift 443f40 85796b c1b6a0
Cedar 572621 ab4a2b e17c49
Pine 67412b b67742 eac683
Mahogany 321318 732d2a aa4937
Bamboo 504221 a89c48 d6c379
Ash 1d1b22 514441 96816a
Rosewood 341a21 733443 b55c50
Cypress 344035 617050 a29969""",
"alloy": """Pewter 363844 828596 c5c5d4
Bronze 4c2f24 a7603c d1a26b
Brass 6b4624 c28e46 f6d279
Copper 712e22 c06c4e efa478
Chrome 697787 b4c3cf e6edf1
Titanium 444958 687585 9ba8b7
Onyx 161923 333544 596070
Bismuth 393353 725e89 c68795
Cobalt 1e2945 3d5792 849dcc
Gold 82501b dfa340 f9e194""",
"dyed": """Carmine 59162a b33249 ed705d
Pacific 102e45 146680 71c8c7
Juniper 1b392e 417057 98b974
Azure 1d325f 386cc1 92c6f1
Sun 945326 e7a32a f9d569
Coral 892c36 db5744 faa474
Ash 242633 53586e 9ca3ba
Lotus 693354 c06488 fab3a1
Linen 756250 caba99 f9ebca
Lilac 413662 8164b3 c7aded""",
"frost": """Winter 6588b6 b7cfea fdfefd
Ice 40759a 89c6d3 d5f4f5
Dawn 97839b ddbdc1 f8dfc5
Powder 8aa4ae cbdee4 fffffa
Arctic 496087 8ca8d1 d3def5
Aurora 38777c 82c7bf d9fdf1
Glacier 315893 6eaee6 b7f7fd
Dusk 605282 a196ca f4cef0
Pearl 847c80 ccbfc5 eee7dc
Fog 585e70 959cae d1dae3""",
"wild": """Meadow 234427 62a147 b2ce58
Alpine 2a4034 567252 87a879
Sage 465436 899b60 bec283
Drought 6f502d bf8833 e6c966
Sunrise 92482a cc733c f9b143
Orchid 392c59 794e94 b278d6
Marsh 193e41 407463 91a35b
Mint 254d3f 4f9e79 9ad596
Prairie 515329 98953c d9c155
Twilight 17263a 325568 609385""",
}
specs="""brick earth Brick 5 10 16 Running bond
tile dyed CeramicTiles 6 6 14 Glazed tile
panel alloy Metal 4 4 16 Service hatch
plank wood WoodPlanks 2 8 16 Deck boards
shingle earth RoofShingles 9 8 20 Scallop roof
ashlar rock Rock 4 6 20 Dressed stone
cobble rock Cobblestone 8 8 16 River cobble
basalt rock Basalt 6 6 24 Column caps
fissure rock Rock 4 5 22 Rift stone
pebble rock Pebble 19 19 10 Gravel bed
hex dyed CeramicTiles 8 10 12 Hex mosaic
scale dyed SmoothPlastic 12 10 10 Enamel scales
sand earth Sand 7 12 20 Dune ripples
snow frost Snow 7 14 24 Wind drifts
slate rock Slate 6 12 18 Layered shale
marble frost Marble 5 4 20 Mineral vein
bark wood Wood 10 5 12 Furrowed bark
linen dyed Fabric 8 8 8 Plain weave
twill dyed Fabric 12 12 8 Diagonal twill
brushed alloy Metal 10 12 12 Brushed alloy
grate alloy Metal 14 14 16 Cross mesh
grass wild Grass 12 14 16 Field grass
plaster earth Plaster 7 6 16 Lime render
diamond alloy DiamondPlate 10 10 12 Tread plate"""
records=[]
for line in specs.splitlines():
    pattern,group,base,cols,rows,studs,title=line.split(maxsplit=6)
    for k,paint in enumerate(paints[group].splitlines()):
        label,*palette=paint.split()
        for finish in ['fresh','weathered','overgrown']:
            key=f'{pattern}-{label.lower()}-{finish}'
            records.append(dict(id=key,name=f'{label} {title.lower()} · {finish}',family=title,
                pattern=pattern,palette=palette,finish=finish,base=base,studs=int(studs),
                columns=int(cols),rows=int(rows),seed=int(hashlib.sha256(key.encode()).hexdigest()[:8],16)))
assert len({r["id"] for r in records})==len(records)==720
out=Path(__file__).resolve().parents[1]/"Assets"/"surfaces.json"
out.parent.mkdir(exist_ok=True)
out.write_text('[\n  '+',\n  '.join(json.dumps(r,ensure_ascii=False) for r in records)+'\n]\n',encoding="utf-8")
