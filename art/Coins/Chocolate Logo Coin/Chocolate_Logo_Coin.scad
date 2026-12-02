// Chocolate Logo Coin
// ---------------------------------------------------------------------------------------------
// A round, two-sided coin made to look like a chocolate coin: a raised, bevelled rim, a ring of
// small beads inside it, a fine milled edge and a flat field carrying the faculty's three-disc logo
// in black. The back carries the logo too, flush, mirrored so it reads right when the coin is turned.
//
// Prints flat, face up, no supports. Two colour parts: the coin (Bambu PLA Metal, Iridium Gold
// Metallic #B39B84) and the logo (black). On the face the logo is inlaid into the field and stands a little proud of it, below the
// rim, so the rim takes the knocks; the back lies on the bed, so its logo is a flush inlay. Logo.svg is built from the supplied artwork by Logo_trace.py
// (thickened for a 30 mm logo; re-run it with the new width if logo_w changes).

/* [Coin] */
coin_d = 40;            // diameter, mm
coin_t = 4.5;           // thickness at the rim, mm
rim_w = 2.6;            // rim width, mm
rim_h = 0.8;            // how far the rim stands above the field, mm
rim_bevel = 0.8;        // 45 deg bevel on the rim's outer top edge, mm
foot_chamfer = 0.4;     // chamfer on the bottom edge (against elephant's foot), mm

/* [Decoration] */
reeds = 120;            // ridges round the milled edge (0 for a plain edge)
reed_depth = 0.3;       // ridge depth, mm
beads = 52;             // beads in the ring inside the rim (0 for none)
bead_d = 0.9;           // bead diameter, mm
bead_h = 0.4;           // how far a bead stands above the field, mm

/* [Logo] */
logo_style = "full";    // [full, disc] full: the three-disc logo; disc: the first disc (the emblem) alone, larger
logo_file = "Logo.svg"; // the full logo (SVG or DXF), next to this file
logo_w = 30;            // full logo width, mm
disc_file = "Logo_Disc.svg";  // the first disc alone (Logo_trace.py --first-disc)
disc_d = 26;            // its diameter, mm (Logo_Disc.svg was thickened for 26)
logo_proud = 0.5;       // how far the logo stands above the field, mm
logo_inlay = 0.6;       // how deep it is inlaid, mm
back_logo = true;       // the logo on the back too: a flush inlay, mirrored
back_inlay = 0.6;       // how deep the back logo is inlaid, mm (it prints as the first layers)
logo_y = 0;             // shift of the logo up / down the face, mm
logo_angle = 45;        // turn of the logo on the face, deg (45 reads level in the isometric gallery view)

/* [Output] */
part = "assembly";      // [assembly, coin, logo, none]
show = "both";          // [both, pair, face, back] what the assembly preview shows (both: face and back side by side for the isometric view; pair: side by side along x, for a view from above)
coin_color = "#B39B84"; // preview colour of the coin (Iridium Gold Metallic); the print colour is set in the build

/* [Hidden] */
lfile = logo_style == "disc" ? disc_file : logo_file;
lw = logo_style == "disc" ? disc_d : logo_w;
R = coin_d / 2;
field_z = coin_t - rim_h;                   // top of the field
field_r = R - rim_w;                        // field radius (foot of the rim's inner slope)
bead_r = field_r - 0.4 - bead_d / 2;        // radius of the bead ring
$fn = 160;

assert(lw / 2 + 0.6 < bead_r - bead_d / 2 || beads == 0, "the logo runs into the bead ring");
assert(field_z + logo_proud < coin_t - 0.2, "the logo must stay below the rim");

// ---------------------------------------------------------------- the coin
// revolved profile: bottom chamfer, edge, bevelled rim top, 45 deg inner slope down to the field
module body() {
    rotate_extrude($fn = max(reeds, 1) * 2 > 160 ? max(reeds, 1) * 2 : 160)
        polygon([[0, 0], [R - foot_chamfer, 0], [R, foot_chamfer], [R, coin_t - rim_bevel],
                 [R - rim_bevel, coin_t], [field_r + rim_h, coin_t], [field_r, field_z], [0, field_z]]);
}
// the milled edge: shallow vertical grooves between the two chamfers
module reeding() {
    if (reeds > 0) for (i = [0:reeds - 1]) rotate(360 * i / reeds + 0.37)
        translate([R, 0, foot_chamfer + 0.3])
            linear_extrude(coin_t - rim_bevel - foot_chamfer - 0.6)
                polygon([[0.01, -0.35 * PI * coin_d / reeds], [-reed_depth, 0], [0.01, 0.35 * PI * coin_d / reeds]]);
}
// the bead ring: low domes on the field (their undersides sit on it, so nothing overhangs)
module bead_ring() {
    if (beads > 0) for (i = [0:beads - 1]) rotate(360 * i / beads + 0.21)
        translate([bead_r, 0, field_z - 0.01]) scale([1, 1, bead_h / (bead_d / 2)])
            difference() { sphere(d = bead_d, $fn = 20); translate([0, 0, -bead_d]) cube(2 * bead_d, center = true); }
}
module logo_shape() { translate([0, logo_y]) resize([lw, 0], auto = [true, true]) import(lfile, center = true); }
module logo_2d() { rotate(logo_angle) logo_shape(); }
// the back: mirrored across the logo's own vertical axis, then turned the same way as the face,
// so both logos lie at the same angle and the back reads right when the coin is turned over
module back_logo_2d() { rotate(logo_angle) mirror([1, 0]) logo_shape(); }
module logo_solid() {
    translate([0, 0, field_z - logo_inlay]) linear_extrude(logo_inlay + logo_proud) logo_2d();
    if (back_logo) linear_extrude(back_inlay) back_logo_2d();
}
module coin() {
    difference() {
        union() { difference() { body(); reeding(); } bead_ring(); }
        logo_solid();
        if (back_logo) translate([0, 0, -1]) linear_extrude(back_inlay + 1) back_logo_2d();   // through the bed face
    }
}

echo(str("Chocolate coin: ", coin_d, " mm x ", coin_t, " mm; field ", 2 * field_r, " mm across, ", rim_h,
         " mm below the rim; logo (", logo_style, ") ", lw, " mm wide, ", logo_proud, " mm proud (", coin_t - field_z - logo_proud,
         " mm below the rim); ", reeds, " edge ridges, ", beads, " beads",
         back_logo ? str("; back logo flush, ", back_inlay, " mm deep") : ""));

// ---------------------------------------------------------------- parts
module coin_colored() { color(coin_color) coin(); color("#111111") logo_solid(); }
// turned over about its y axis, lying back up
// turned over about the logo's own vertical axis (as you would turn it to read the back)
module turned() { rotate(logo_angle) translate([0, 0, coin_t]) rotate([0, 180, 0]) rotate(-logo_angle) children(); }
if (part == "assembly") {
    if (show == "face") coin_colored();
    else if (show == "back") turned() coin_colored();
    else if (show == "pair") {   // face left, back right, both read from above
        translate([-0.6 * coin_d, 0, 0]) coin_colored();
        translate([0.6 * coin_d, 0, 0]) turned() coin_colored();
    }
    else {   // face and back side by side, along x + y so they sit level in the isometric view
        translate([-0.4 * coin_d, -0.4 * coin_d, 0]) coin_colored();
        translate([0.4 * coin_d, 0.4 * coin_d, 0]) turned() coin_colored();
    }
} else if (part == "coin") {
    coin();
} else if (part == "logo") {
    logo_solid();
}
