# Silica Bead Strainer

A round sieve for reconditioning silica gel. Pour the beads in and shake it over a bin: dust and
broken fragments fall through, and every bead of **3 mm or more** stays in.

| Isometric | From above |
|---|---|
| <img src="Silica_Bead_Strainer.png" width="360"> | <img src="Silica_Bead_Strainer_Top.png" width="360"> |

The images are renders, not photos.

## Two sizes

| Package | Keeps beads of | Openings | Handle label |
|---|---|---|---|
| `Silica_Bead_Strainer.3mf` | 3 mm and up | 2.6 mm | "3 mm" |
| `Silica_Bead_Strainer_3.5mm.3mf` | 3.5 mm and up | 3.1 mm (50 wall slots) | "3.5 mm" |

Both come from the same source; the variant only sets `bead_min = 3.5`. The bead size is engraved
0.6 mm deep on both faces of the handle and reads normally from either side, so the two strainers
can't be mixed up.

<img src="Silica_Bead_Strainer_3.5mm_Label.png" width="480" alt="The 3.5 mm variant's handle with its engraved label">

## How it keeps the beads

A sphere only passes a hexagon if it is smaller than the distance across the flats, and only passes
a slot if it is narrower than the slot. So every opening is drawn **2.6 mm across** (`bead_min`
3.0 minus a 0.4 mm margin). Printed holes come out about 0.1–0.2 mm smaller still, which only adds
to the margin.

| | mm |
|---|---|
| Bowl | 75 across outside (71.4 inside), 25 tall, 23.4 deep inside (about 94 ml) |
| Overall | 134 × 75 × 25, with the handle |
| Floor | 1.6 thick, a hexagon grid: 2.6 across the flats, 1.2 bars |
| Wall | 1.8 thick; 56 vertical slots 2.6 wide, 15 tall, with 1.6 bars |
| Handle | 60 long, 4 thick, 25 tall at the bowl tapering to 14, with a 7 mm hanging hole |

## Printing

- Stands on its floor, no supports. Bambu Lab H2C project, 0.20 mm Standard, 35 % infill, one
  colour: Cyan `#0086D6` (any colour works).
- The floor holes are vertical through a flat plate. The wall slots end in 45° points and the
  hanging hole has a 45° roof, so nothing needs bridging. Mesh check: 0 open / non-manifold
  edges, one shell, under 0.2 % of the surface past 60° (the tops of the engraved letters).
- The handle is a fin standing on the bed: tall where it joins the bowl, so it stays stiff when
  you shake a full load.
- About 6 g at typical infill (18 g solid). Not yet sliced with Bambu Studio: the build ran where
  Bambu Studio is not installed, so check the slice preview before printing.

## Customizer

| Variable | What it does |
|---|---|
| `bead_min`, `hole_margin` | Smallest bead to keep, and how much smaller the openings are drawn |
| `outer_d`, `height`, `wall`, `floor_t` | The bowl |
| `rib`, `slot_rib` | Bar widths between the floor holes and the wall slots |
| `solid_bottom`, `solid_top` | Solid bands at the foot of the wall and at the rim |
| `handle_len`, `handle_t`, `handle_end_h`, `hang_d` | The handle |
| `label`, `label_size`, `label_depth` | Text engraved on the handle (empty: the bead size, e.g. "3.5 mm") |

If your beads are a different size, set `bead_min` to the smallest you want to keep. If a test
print lets small beads through, raise `hole_margin`; if fragments stick, lower it a little. Any
change needs the package rebuilt:

```bash
python tools/build_design.py "Household/Silica Bead Strainer/Silica_Bead_Strainer.scad" \
    --name "Silica Bead Strainer" --out "Household/Silica Bead Strainer" --part strainer=#0086D6
python tools/build_design.py "Household/Silica Bead Strainer/Silica_Bead_Strainer.scad" \
    --name "Silica Bead Strainer 3.5mm" --out "Household/Silica Bead Strainer" \
    --define bead_min=3.5 --part strainer=#0086D6
```
