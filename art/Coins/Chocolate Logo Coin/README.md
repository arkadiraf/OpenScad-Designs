# Chocolate Logo Coin

A round coin made to look like a chocolate coin, **50 mm across and 5 mm thick**. It has a raised,
bevelled rim, a ring of small beads inside it and a fine milled edge. The faculty's three-disc logo
sits on a flat field, inlaid in black.

| Isometric | Face |
|---|---|
| <img src="Chocolate_Logo_Coin.png" width="320"> | <img src="Chocolate_Logo_Coin_Top.png" width="260"> |

The images are renders, not photos.

## Printing

- Prints flat, face up, no supports. Bambu Lab H2C project, 0.20 mm Standard, 35 % infill.
- Two parts, each on its own filament: **Coin** Brown `#9D432C` (milk chocolate) and **Logo**
  Black `#000000`. Black on Cocoa Brown `#6F5034` (dark chocolate) would barely show; for a
  foil-wrapped look, swap filament 1 to Gold `#E4BD68` in Bambu Studio.
- The logo is inlaid 0.6 mm into the field and stands 0.5 mm proud of it, still 0.4 mm below the
  rim, so the rim takes the knocks.
- Mesh check: 0 open / non-manifold edges on both parts. The coin is one shell; the logo is 13
  pieces (the disc segments).
- The 6.3 % "past 60°" in the check is the underside of the logo, which sits on the floor of its
  pocket in the coin. That isn't a real overhang. Nothing else overhangs: the beads are low domes
  standing on the field.
- About 3 g at typical infill (10 g solid). Not yet sliced with Bambu Studio: the build ran where
  Bambu Studio is not installed, so check the slice preview before printing.
- The emblem in the first disc is about 6 mm tall. `Logo_trace.py` thickens its strokes by 0.1 mm
  a side for a 0.4 mm nozzle; expect the finest slits to close up.

## Customizer

| Variable | What it does |
|---|---|
| `coin_d`, `coin_t` | Diameter and thickness |
| `rim_w`, `rim_h`, `rim_bevel`, `foot_chamfer` | The rim and the edge chamfers |
| `reeds`, `reed_depth` | The milled edge (0 ridges for a plain edge) |
| `beads`, `bead_d`, `bead_h` | The bead ring (0 for none) |
| `logo_w`, `logo_proud`, `logo_inlay`, `logo_y`, `logo_angle` | Logo size, relief and placement (45° reads level in the gallery's isometric view) |
| `part` | `assembly` to look at; `coin` and `logo` are the two colour parts |

Any change needs the parts exported again:

```bash
python tools/build_design.py "art/Coins/Chocolate Logo Coin/Chocolate_Logo_Coin.scad" \
    --name "Chocolate Logo Coin" --out "art/Coins/Chocolate Logo Coin" \
    --part coin=#9D432C --part logo=#000000
```

## The logo

`Logo.svg` is the logo traced for the Rooted Tree Deck Holder, built from the supplied artwork by
`Logo_trace.py` (needs potrace):

```bash
python Logo_trace.py Logo_source.png Emblem_source.png Logo.svg --plaque-w 37
```

If you change `logo_w`, re-run the script with the same `--plaque-w`, so the emblem's thickening
matches the printed size.
