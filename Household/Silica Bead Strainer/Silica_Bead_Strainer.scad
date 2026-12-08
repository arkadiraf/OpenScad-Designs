// Silica Bead Strainer
// ---------------------------------------------------------------------------------------------
// A round sieve for reconditioning silica gel: pour the beads in, shake, and the dust and broken
// fragments fall through while every bead of bead_min (3 mm) or more stays in.
//
// Step 1 is the bead: no hole may let a sphere of bead_min through. A sphere passes a hexagon only
// if it is smaller than the distance across the flats, and a slot only if it is narrower than the
// slot, so every opening is hole_w across, bead_min minus a margin. Printed holes come out about
// 0.1-0.2 mm smaller still, which only adds to the margin.
//
// Prints standing on its floor, no supports, one colour:
// - the floor is a hexagon grid (holes vertical through a flat plate);
// - the wall has a band of vertical slots with pointed 45 deg tops;
// - the handle is a fin standing on the bed, stiff for shaking, with a teardrop hanging hole.

/* [Beads] */
bead_min = 3.0;         // smallest bead to keep, mm
hole_margin = 0.4;      // how much smaller than bead_min the openings are drawn, mm

/* [Bowl] */
outer_d = 75;           // outside diameter of the bowl, mm
height = 25;            // overall height, mm
wall = 1.8;             // wall thickness, mm
floor_t = 1.6;          // floor thickness, mm
rib = 1.2;              // width of the bars between floor holes, mm
slot_rib = 1.6;         // width of the bars between wall slots, mm
solid_bottom = 3;       // solid band at the foot of the wall, mm
solid_top = 5;          // solid band at the rim, mm

/* [Handle] */
handle_len = 60;        // how far the handle reaches out from the wall, mm
handle_t = 4;           // handle thickness, mm
handle_end_h = 14;      // handle height at its tip, mm
hang_d = 7;             // hanging hole diameter, mm (0 for none)

/* [Label] */
label = "";             // text engraved on both sides of the handle ("" = the bead size, e.g. "3.5 mm")
label_size = 6;         // text height, mm
label_depth = 0.6;      // engraving depth, mm
label_font = "Liberation Sans:style=Bold";

/* [Output] */
part = "strainer";      // [strainer, none]

/* [Hidden] */
label_text = label != "" ? label : str(bead_min, " mm");
hole_w = bead_min - hole_margin;            // every opening: across the flats / slot width
R_in = outer_d / 2 - wall;
R_out = R_in + wall;
hex_pitch = hole_w + rib;                   // centre to centre along a row
slot_pitch = hole_w + slot_rib;
n_slots = floor(2 * PI * R_out / slot_pitch);
slot_z0 = floor_t + solid_bottom;
slot_z1 = height - solid_top;               // top of the slot's straight part + point
handle_gap = 2 * asin((handle_t / 2 + 3) / R_out);   // angle kept solid where the handle joins
$fn = 180;

// ---------------------------------------------------------------- the floor
module hex(af) { circle(d = af / cos(30), $fn = 6); }   // af: across the flats
module floor_holes_2d() {
    rmax = R_in - 1.5;                      // a solid ring inside the wall
    dy = hex_pitch * sin(60);
    for (j = [-ceil(rmax / dy):ceil(rmax / dy)]) for (i = [-ceil(rmax / hex_pitch) - 1:ceil(rmax / hex_pitch) + 1])
        let(x = (i + (j % 2 == 0 ? 0 : 0.5)) * hex_pitch, y = j * dy)
            if (norm([x, y]) + hole_w / 2 / cos(30) < rmax) translate([x, y]) rotate(30) hex(hole_w);
}
module floor_plate() { linear_extrude(floor_t) difference() { circle(r = R_out); floor_holes_2d(); } }

// ---------------------------------------------------------------- the wall
// a slot: straight sides, a 45 deg point at the top so it bridges nothing
module slot_2d() {
    h = slot_z1 - slot_z0 - hole_w / 2;     // straight part
    polygon([[-hole_w / 2, 0], [hole_w / 2, 0], [hole_w / 2, h], [0, h + hole_w / 2], [-hole_w / 2, h]]);
}
module wall_tube() { difference() { cylinder(r = R_out, h = height); translate([0, 0, -1]) cylinder(r = R_in, h = height + 2); } }
module wall_slots() {
    for (k = [0:n_slots - 1]) let(a = 360 * (k + 0.5) / n_slots)
        if (abs(a - 180) > handle_gap / 2 + 360 / n_slots / 2)          // the handle is at 180 deg
            rotate(a) translate([R_in - 1, 0, slot_z0]) rotate([90, 0, 90])
                linear_extrude(wall + 2) slot_2d();
}

// ---------------------------------------------------------------- the handle
// a fin on the bed: full height at the wall, tapering to handle_end_h, round tip
module handle() {
    L = handle_len;
    rotate(180) translate([R_in + wall / 2, handle_t / 2, 0]) rotate([90, 0, 0]) linear_extrude(handle_t)
        difference() {
            hull() {
                square([1, height]);
                translate([L - handle_end_h / 2, handle_end_h / 2]) circle(d = handle_end_h);
            }
            // teardrop hanging hole: a circle with a 45 deg roof, so it prints without support
            if (hang_d > 0) translate([L - handle_end_h / 2, handle_end_h / 2]) {
                circle(d = hang_d);
                rotate(45) square(hang_d / 2);
            }
        }
}

// the label, engraved into both faces of the fin, reading normally from either side
module label_cuts() {
    L = handle_len;
    x = (L - handle_end_h) / 2 + 3;                 // along the handle, clear of the hanging hole
    y = min(height, handle_end_h) / 2 + 1;
    module txt() { translate([x, y]) text(label_text, size = label_size, font = label_font, halign = "center", valign = "center"); }
    rotate(180) translate([R_in + wall / 2, 0, 0]) {
        translate([0, -handle_t / 2 + label_depth, 0]) rotate([90, 0, 0]) linear_extrude(label_depth + 0.01) txt();
        translate([x, 0, 0]) mirror([1, 0, 0]) translate([-x, 0, 0])      // the far face: flipped so it reads normally
            translate([0, handle_t / 2 - label_depth, 0]) rotate([-90, 0, 0]) mirror([0, 1]) linear_extrude(label_depth + 0.01) txt();
    }
}
module strainer() {
    union() {
        floor_plate();
        difference() { wall_tube(); wall_slots(); }
        difference() {
            handle();
            translate([0, 0, -1]) cylinder(r = R_in, h = height + 2);
            if (label_text != "" && label_depth > 0) label_cuts();
        }
    }
}

echo(str("Silica bead strainer: ", outer_d, " mm across (", 2 * R_in, " inside), ", height, " mm tall (about ",
         round(PI * R_in * R_in * (height - floor_t) / 1000), " ml); openings ", hole_w,
         " mm across (keeps beads of ", bead_min, " mm and up); ", n_slots, " wall slots, ",
         slot_z1 - slot_z0, " mm tall; handle ", handle_len, " mm, labelled \"", label_text, "\""));

if (part == "strainer") color("#0086D6") strainer();
