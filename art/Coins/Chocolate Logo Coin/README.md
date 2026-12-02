# Chocolate Logo Coin

A round, two-sided coin made to look like a chocolate coin, **40 mm across and 4.5 mm thick**. The
face has a raised, bevelled rim, a ring of small beads inside it and a flat field with the faculty's
three-disc logo, inlaid in black. A fine milled edge runs round the coin. The back is flat, with the
same logo inlaid flush.

<img src="Chocolate_Logo_Coin.png" width="600" alt="The face (left) and the back (right)">

| Face | Back |
|---|---|
| <img src="Chocolate_Logo_Coin_Top.png" width="260"> | <img src="Chocolate_Logo_Coin_Back.png" width="260"> |

The images are renders, not photos.

## Printing

- Prints flat, face up, no supports. Bambu Lab H2C project, 0.20 mm Standard, 35 % infill.
- Two parts, each on its own filament: **Coin** Brown `#9D432C` (milk chocolate) and **Logo**
  Black `#000000`. Black on Cocoa Brown `#6F5034` (dark chocolate) would barely show; for a
  foil-wrapped look, swap filament 1 to Gold `#E4BD68` in Bambu Studio.
- On the face the logo is 30 mm wide, inlaid 0.6 mm into the field and standing 0.5 mm proud of
  it, still 0.3 mm below the rim, so the rim takes the knocks.
- The back lies on the bed, so its logo is a flush inlay 0.6 mm deep and prints as the first
  layers. It is mirrored in the model, so it reads the right way when you turn the coin over.
- Mesh check: 0 open / non-manifold edges on both parts. The coin is one shell; the logo is 20
  pieces (10 disc segments on each side).
- The 9.9 % "past 60°" in the check is surfaces that rest on the black logo: the face logo's
  underside on its pocket floor, and the coin's pocket ceiling over the back logo. Neither is a
  real overhang. Nothing else overhangs: the beads are low domes
  standing on the field.
- About 2 g at typical infill (6 g solid). Not yet sliced with Bambu Studio: the build ran where
  Bambu Studio is not installed, so check the slice preview before printing.
- The emblem in the first disc is about 5 mm tall. `Logo_trace.py` thickens its strokes by 0.1 mm
  a side for a 0.4 mm nozzle; expect the finest slits to close up.

## Customizer

| Variable | What it does |
|---|---|
| `coin_d`, `coin_t` | Diameter and thickness |
| `rim_w`, `rim_h`, `rim_bevel`, `foot_chamfer` | The rim and the edge chamfers |
| `reeds`, `reed_depth` | The milled edge (0 ridges for a plain edge) |
| `beads`, `bead_d`, `bead_h` | The bead ring (0 for none) |
| `logo_w`, `logo_proud`, `logo_inlay`, `logo_y`, `logo_angle` | Logo size, relief and placement (45° reads level in the gallery's isometric view) |
| `back_logo`, `back_inlay` | The logo on the back (flush) |
| `part` | `assembly` to look at; `coin` and `logo` are the two colour parts |
| `show` | What the assembly shows: `both` (face and back side by side), `face` or `back` |

Any change needs the parts exported again:

```bash
python tools/build_design.py "art/Coins/Chocolate Logo Coin/Chocolate_Logo_Coin.scad" \
    --name "Chocolate Logo Coin" --out "art/Coins/Chocolate Logo Coin" \
    --part coin=#9D432C --part logo=#000000
```

## The logo

`Logo.svg` uses the same artwork as the Rooted Tree Deck Holder's logo. It is built from the supplied artwork by
`Logo_trace.py` (needs potrace), at the coin's 30 mm:

```bash
python Logo_trace.py Logo_source.png Emblem_source.png Logo.svg --plaque-w 30
```

If you change `logo_w`, re-run the script with the same `--plaque-w`, so the emblem's thickening
matches the printed size.
