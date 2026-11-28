// 1S Pi Zero drone: a single-18650 quad on a 2.0 mm PCB frame, flown by a Raspberry Pi Pico 2 W.
//
// The frame is a printed circuit board and the middle of a stack:
//   top      Pi Zero 2 W, on four M2.5 posts of the battery harness
//            the 18650 cell, lying on the PCB; its tabs are soldered to pads at both ends
//   PCB      motors on top at the arm ends; charging/protection and power on the board
//   bottom   the four DYS XSD 7A ESCs, soldered on pin headers under the arms
//            the flight-controller module (custom PCB, Pico 2 W on its top), hung on M2 standoffs
//            from the SAME four screws that hold the battery cover, and
//            plugged into the frame on 2.00 mm headers so it can be swapped; the ICs and the
//            Crazyflie Flow deck v2 on its underside
//            the landing gear: two printed skids (front, rear) on their own four M2 screws near
//            the ends of the centre plate, so they swap without touching the cover or the FC
// The frame feeds the Pi 5.1 V over J1; the Pi's UART comes from the FC module (JST-SH).
//
// The electronics come from KiCad (KiCad-Designs/Drone_1S_Pico2W): its export_scad.py writes
// 1S_PiZero_electronics.scad (FC outline, part positions, board thicknesses), included below.
// The frame outline here is the master for the KiCad frame (part = "pcb_outline" -> DXF).
//
// Printed parts: the battery harness (a cover of three hoops that lifts straight off the
// soldered cell, open between them and along the top for airflow, carrying the Pi posts and two
// bosses at the front), the camera harness (a 45-degree pad that
// the camera head's adhesive back sticks to, screwed to those bosses) and the landing gear (two skids round the
// FC module, each with two legs).
//
// Step 1 is the bought parts, simplified to their envelopes; every size is a Customizer
// variable. Step 2 is the frame and the printed parts, all derived from them.
//
// Axes: x forward (camera side), y left, z up; z = 0 is the underside of the PCB.
//
// Parts: pcb (3D board), pcb_outline (2D, export as DXF for the board house), cradle, cam_mount,
// gear (printed, in flight position), print (the printed parts laid out for the bed),
// electronics (the two boards and their parts only, for reviewing the KiCad placement), and
// cradle_print / cam_mount_print / gear_print (each one alone in its print orientation).

include <1S_PiZero_electronics.scad>   // generated from KiCad: kc_fc_outline, kc_fc_parts, kc_frame_parts, ...

/* [Battery: 18650] */
bat_d   = 18.4;   // [17:0.1:19] cell diameter
bat_len = 65.2;   // [60:0.1:70] cell length
tab_pad = 3;      // [1:0.5:6] length of the solder pad beyond each end of the cell

/* [Motors and props] */
wheelbase   = 140;  // [100:1:180] motor-to-motor diagonal; 140 keeps the props clear of the Pi and camera
// RCINPOWER GTS V3 1203 drawing: bell 15.76, body 9.9 incl. a 1.4 mm cross-shaped base,
// shaft 1.5 mm protruding 4.8, base holes 4 x M2 in a cross, 9 mm apart across.
motor_base_d = 12;   // [8:0.1:18] span of the cross-shaped base
motor_base_t = 1.4;  // [0.5:0.1:3]
motor_bell_d = 15.76; // [12:0.01:18]
motor_h      = 9.9;  // [6:0.1:18] base to top of bell
motor_shaft  = 4.8;  // [2:0.1:8] shaft above the bell
motor_hole_pcd = 9;  // [6:0.1:12] the M2 holes sit on a circle of this diameter, 90 deg apart
motor_hole_d  = 2.2; // [1.4:0.1:3]
motor_shaft_hole = 4.0; // [0:0.5:7] clearance for the shaft end and its clip under the motor
prop_d      = 63.5; // [50:0.5:80] 2520 = 2.5 inch

/* [ESC: DYS XSD 7A, under the arms] */
// The ESC rests on the plastic of two standard 2.54 mm headers soldered into the frame. The pins
// run down past its two short edges and are soldered to its end pads: 4 at the inner end
// (power, ground, signal), 3 at the motor end (the phases).
esc_l = 16.2;  // [10:0.1:25] DYS: 16.2 x 11 x 4 mm
esc_w = 11;    // [5:0.5:14]
esc_t = 4;     // [1:0.5:6] board + parts
esc_board_t = 1.0;   // [0.6:0.1:1.6] the ESC's own PCB
esc_pins_in  = 4;    // [2:1:6] pins at the inner end
esc_pins_out = 3;    // [2:1:6] pins at the motor end
pitch        = 2.54;
header_h     = 2.5;  // [1:0.1:4] standard header plastic
pin_gap      = 0.3;  // [0:0.1:1] ESC edge to the pin face
esc_radius = 47;     // [30:0.5:60] distance of the ESC centre from the frame centre

/* [Flight controller module: Pico 2 W on a custom PCB, under the frame] */
// The board outline and every part position come from KiCad (1S_PiZero_electronics.scad).
// Top (facing the frame): the Pico 2 W and two male 1x10 2.00 mm headers that plug up into
// female SMD sockets on the frame's underside. Bottom: the ICs and the Crazyflie deck connectors.
// It hangs on the four cover screws (crad_hole): cover boss - frame - standoff - FC.
fc_size   = kc_fc_size;  // FC outline bounding box, from KiCad (minimum outline: Pico band, deck, ears)
fc_standoff = kc_b2b_standoff;  // FC top to frame bottom = M2 standoff = mated header + socket height
fc_sto    = fc_standoff;         // M2 standoff length, female-female
sto_af    = 4;    // [3:0.5:5] M2 standoff hex, across flats
b2b_plastic = kc_b2b_male_plastic;   // male header plastic on the FC (Bitcraze pins)
b2b_sock_h  = kc_b2b_socket_h;       // Bitcraze female deck connector on the frame underside
b2b_pin     = kc_b2b_male_pin;       // mating pin above the plastic, trimmed
// Pico 2 W datasheet: 51 x 21 x 1 mm, micro USB overhanging the USB end by 1.3 mm.
pico_t     = 1.0;
pico_usb   = [5.6, 8.0, kc_pico_top - 1.0];   // [along, across, height above the Pico PCB]: 2.73 mm (KiCad-RP-Pico 3D model)
pico_parts = 1.2;               // [0.5:0.1:3] envelope of the other top-side parts (to check)
fc_deck_rows = 22;  // Crazyflie deck rows, centre to centre (Bitcraze deck template), 2.00 mm pitch
// Sensors on the FC underside, drawn from their KiCad pads (sizes from Bosch STEP models):
bmi088_size = [4.5, 3.0, 1.0];    // LGA-16
bmp388_size = [2.0, 2.0, 0.75];   // LGA-10
// Chip passives (design rule: 0603 R/C, 0805 / 1206 for bulk capacitors), L x W x H:
chip_sizes = [["0603", [1.6, 0.8, 0.8]], ["0805", [2.0, 1.25, 1.0]], ["1206", [3.2, 1.6, 1.1]]];
b3u_size = [3.0, 2.5, 1.2];     // Omron/Aratas B3U-1000P body 1.2 mm (datasheet); plunger to 1.6 mm

/* [Flow deck v2, under the FC module] */
flow_deck = true;
// Bitcraze Flow deck v2 datasheet + mechanical drawing (bitcraze/hardware): 21.079 x 27.940 mm,
// 4 mm thick overall, connector rows along x (FRONT arrow along the rows), pin 1 at the front.
// Its Bitcraze female deck connectors (SMD, 20.5 x 2.0 x 2.1 mm) are on its top; the FC carries
// male 2.00 mm SMD headers pointing down into them.
deck_l = 21.079;  // along the connector rows (x)
deck_w = 27.94;   // across them (y)
deck_t = 0.8;     // [0.6:0.1:1.6] deck PCB (assumed; datasheet gives only the 4 mm overall)
deck_sock_h = 2.1;          // Bitcraze female deck connector height
deck_hdr_plastic = 2.77;    // [1.5:0.01:3] Samtec TMM-110-04-L-S-SM: 1.50 mm plastic, 1.27 mm above the FC (drawing F-226)
deck_gap = deck_hdr_plastic + deck_sock_h;   // FC underside to deck top
deck_sens_h = 4 - deck_sock_h - deck_t;      // sensors below the deck PCB, so the deck is 4 mm overall
// Sensor positions on the deck underside, from the product photo (approximate): PMW3901 (6 x 6
// COB, Flow breakout layout) in the middle, VL53L1x (4.9 x 2.5, KiCad ST_VL53L1x) in front of it.
pmw_c  = [0, 0];
vl53_c = [5.2, 0];
// Nominal fields of view (full angle; to check against the PixArt / ST datasheets)
pmw_fov  = 42;
vl53_fov = 27;

/* [PCB frame] */
pcb_t     = kc_frame_t;  // 2.0 mm, set in KiCad (design.py FRAME thickness)
center_l  = 80;   // [60:1:100] centre plate length (x)
center_w  = 44;   // [40:1:60] centre plate width (y)
arm_w     = 12;   // [6:0.5:16] at least the ESC width
motor_pad_r = 9;  // [6:0.5:14]
corner_r  = 4;    // [0:0.5:10]
arm_fillet = 3;   // [0:0.5:8] where the arms meet the centre plate; small, to stay out of the prop wash

/* [Pi Zero 2 W, on top] */
pi_l = 65;   // [60:0.5:70]
pi_w = 30;   // [25:0.5:35]
pi_hole_x = 58;  // [50:0.5:62]
pi_hole_y = 23;  // [18:0.5:28]
pi_t = 1.4;
pi_gap = 2.0;   // [1:0.5:6] between the harness top and the Pi's underside

/* [Camera: Waveshare RPi Zero v1.3, flex strip with adhesive back] */
cam_w      = 9;   // [6:0.5:14] width of the camera head (and of the flex there)
cam_head_l = 11;  // [6:0.5:20] length of the head along the flex, the part glued down
cam_lens   = 8;   // [5:0.5:10] lens housing, square
cam_lens_h = 5;   // [2:0.5:8] lens housing height above the flex
cam_flex_len = 60; // [30:1:120] flex from the head to the Pi connector (display only)
cam_flex_up = true; // the flex leaves the head at the top edge of the pad (false: bottom edge)
cam_tilt = 45;    // [0:5:90] degrees below the horizon
cam_reach = 16;   // [4:0.5:30] distance of the camera centre in front of the harness block; puts the
                  // lens in front of the prop guard's front bridge
boss_z = 9;       // [6:0.5:22] height of the camera harness screws (the front blocks end 3 mm above);
                  // low, so the harness passes under the guard's front beam

/* [Harness] */
wall      = 2.0;  // [1.2:0.2:4] hoop and plate thickness
hoop_w    = 5;    // [3:0.5:10] width of each hoop over the cell
rail_w    = 6;    // [4:0.5:8]
rail_h    = 2;    // [1.5:0.5:4]

/* [Landing gear] */
// Two identical skids, front and rear: a beam across the frame under the ends of the centre plate,
// an M2.5 boss with a heat-set insert at each end (screw from the frame top), a leg from each end.
// On their own holes, so the gear swaps without touching the battery cover or the FC module.
gear_t    = 2;    // [1.5:0.5:4] beam thickness
gear_bar  = 4;    // [2:0.5:8] beam width (along x)
gear_hole = [35, 18.5];  // landing-gear holes: near the front / rear end of the centre plate, outside the cover rails
gear_hole_d = 2.7;       // M2.5 clearance (2026-11-28: gear on M2.5 bolts; was 2.2 for M2)
leg_r     = 2.2;  // [1.5:0.1:4]
foot_x    = 42;   // [30:1:60]
foot_y    = 34;   // [20:1:50]
ground_clear = 10; // [4:1:30] under the Flow deck

/* [Prop guard (optional)] */
// One printed frame under the PCB: a pad under each motor, held by the motor screws (which get
// longer), three spokes out of the prop wash of the frame, and a band close round each prop on
// posts. Printed upright with no supports: posts and bridges stand on the bed, and the band
// comes down onto each post in 45-degree arches.
prop_guard  = true;
guard_gap   = 1.5;   // [0.5:0.25:5] prop tip to the band
guard_wall  = 1.2;   // [0.8:0.2:2.4] band and bridge thickness (3 lines)
guard_t     = 1.6;   // [1:0.2:3] pad and spoke thickness, under the frame
guard_below = 2.5;   // [1:0.5:6] band below the prop plane
guard_above = 4.5;   // [2:0.5:10] band above the prop plane
guard_posts = 12;    // [6:1:24] posts per ring, where they clear the frame
guard_cover = 270;   // [180:15:360] degrees of each prop the band covers; the gap faces the frame centre
guard_beam  = 2.5;   // [1.5:0.5:5] depth of the front bridge's top beam, over the camera
spoke_w     = 2.5;   // [1.5:0.5:5]

/* [Connectors: JST] */
// Pi power over JST PH (2.0 mm, 2 pins, through-hole, vertical) on the frame top next to the Pi's
// GPIO end (KiCad J8 sits on these holes). The Pico's USB (the Pi is its host) comes from the FC
// through the board-to-board headers to a JST-SH 4 on the frame top (KiCad J7), and its SWD to an
// optional JST-SH 3 next to it (KiCad J9, not fitted by default); both SMD, drawn from the export.
ph_pitch = 2.0;
ph_hole  = 0.75;  // [0.6:0.05:1.2] drill for the PH pins (JST ePH, as the KiCad footprint)
ph_body  = [4.5, 6.0];   // [depth, height] of a B2B-PH-K-S header; width = (n - 1) x pitch + 4
gh_pitch = 1.25;
sh_h     = 2.95;  // JST SH side-entry header height (SM04B-SRSS-TB; to check)
gh_body  = [4.25, 4.25]; // [depth, height] of an SMxxB-GHS-TB header; width = (n - 1) x pitch + 4.25 (tabs)

/* [Hardware] */
// Every screw that goes into a printed part goes into a brass heat-set insert, since the cover
// comes off whenever the cell or the Pi is serviced. The FC module hangs on nylon screws, spacers and
// nuts (light, and they keep metal away from its IMU). Screw lengths are picked below from the
// stack each one clamps.
ins_m2  = [3.6, 3.0, 3.2];   // M2 insert: outside diameter, length, hole to melt it into
ins_m25 = [4.0, 4.0, 3.6];   // M2.5 insert, in the top of each Pi post
ins_gear = ins_m25;          // landing-gear skid inserts (M2.5, 2026-11-28)
motor_thread = 2.0;          // [1:0.5:4] usable thread depth in the motor base
show_hardware = true;

/* [Output] */
part = "assembly"; // [assembly, electronics, fc, pcb, pcb_outline, cradle, cam_mount, gear, guard, print, cradle_print, cam_mount_print, gear_print, guard_print, none]
show_props = true;
show_electronics = true;

/* [Hidden] */
echo_dims = false;   // set by 1S_PiZero_verify.py
slice_z   = 5;       // height of part="cradle_slice", for the same script
echo_bom  = false;   // set by 1S_PiZero_bom.py
clash     = "pcb";   // body tested by part="guard_clash"
$fn = 40;
eps = 0.01;
L        = wheelbase / (2 * sqrt(2));          // motor x and y
motors   = [[L, L], [L, -L], [-L, -L], [-L, L]];
bat_r    = bat_d / 2;
fit_r    = bat_r + 0.25;                        // cell clearance inside the hoops
z_bc     = pcb_t + bat_r;                       // cell axis: the cell lies on the PCB
hoop_x   = [-pi_hole_x / 2, 0, pi_hole_x / 2];  // the outer hoops carry the Pi posts
rail_in  = fit_r;                                // rails outside the cell, so the cover lifts off
// M2 through cover, PCB and gear: just outside the rails, so the front ones clear the camera
// blocks and a driver reaches them past the Pi's edge
// ... and at x = +-24, clear of the prop guard's rings, which pass over the frame's corners
crad_hole = [24, rail_in + rail_w + 2.05];
rail_end = bat_len / 2 + 5;                      // rails run past the cell ends, under the gables
hoop_top = z_bc + fit_r + 1 + wall;              // flat top of the hoops
z_pi_bot = hoop_top + pi_gap;
z_pi_top = z_pi_bot + pi_t;
post_top = z_pi_bot;                             // the Pi sits on the printed posts, screwed into inserts
post_y   = pi_hole_y / 2;
block_t  = 4;                                    // camera harness block
prop_z   = pcb_t + motor_h + 0.5;                // prop hub on the shaft, just above the bell
z_fct    = -fc_standoff;                         // FC module top (faces the frame)
z_fc     = z_fct - kc_fc_t;                      // FC module bottom
z_deck   = z_fc - deck_gap - deck_t;             // deck board bottom
z_sensor = z_deck - deck_sens_h;                 // lowest point of the deck (sensor faces)
z_foot   = (flow_deck ? z_sensor : z_fc - 2) - ground_clear;
gear_x   = gear_hole[0];                         // skid beams at x = +-gear_x
gear_y   = center_w / 2 - 0.5;

// Frame connectors: [name, side, type, pins, [x, y], rotation, signals]
connectors = [
    ["J8 Pi power", "top",    "PH", 2, [-6, center_w / 2 - 3],    0,  "5V1, GND"]   // KiCad J8
];

// Camera placement: centre in front of the block, lens along cam_n.
cam_c = [rail_end + block_t + cam_reach, 0, boss_z - 5];

// --------------------------------------------------------------------------------------------
// Library

module rrect(size, r) {
    offset(r) square([size[0] - 2 * r, size[1] - 2 * r], center = true);
}
module rbox(size, r, h) linear_extrude(h) rrect(size, r);
module rod(a, b, r) hull() { translate(a) sphere(r, $fn = 16); translate(b) sphere(r, $fn = 16); }
function arm_dir(m) = m / norm(m);
function perp(u) = [-u[1], u[0]];

// Two header rows just past the ESC's short edges: esc_pins_in at the inner end, esc_pins_out
// at the motor end. esc_row(m, s) is the centre of a row (s = -1 inner, +1 outer).
row_off = esc_l / 2 + pin_gap + 0.32;                // ESC centre to a row's pin centres
function esc_row(m, s) = (esc_radius + s * row_off) * arm_dir(m);
function row_n(s) = s < 0 ? esc_pins_in : esc_pins_out;
function esc_pins(m) = let(p = perp(arm_dir(m)))
    [for (s = [-1, 1]) for (k = [0:row_n(s) - 1]) esc_row(m, s) + (k - (row_n(s) - 1) / 2) * pitch * p];

// JST connectors: pin positions in plan, and a simplified body on the frame's top or underside.
function conn_pitch(c) = c[2] == "PH" ? ph_pitch : gh_pitch;
function conn_size(c) = c[2] == "PH" ? [(c[3] - 1) * ph_pitch + 4, ph_body[0], ph_body[1]]
                                     : [(c[3] - 1) * gh_pitch + 4.25, gh_body[0], gh_body[1]];
function conn_pins(c) = [for (k = [0:c[3] - 1]) let(u = (k - (c[3] - 1) / 2) * conn_pitch(c))
    c[4] + u * [cos(c[5]), sin(c[5])]];
module connector(c) let(s = conn_size(c), top = c[1] == "top")
    translate(concat(c[4], top ? pcb_t : -s[2])) rotate(c[5])
        color(c[2] == "PH" ? "WhiteSmoke" : "Wheat") translate([-s[0] / 2, -s[1] / 2, 0]) cube(s);

// Closest distance in plan from any prop disc edge to a point (negative: under the disc).
function prop_clear(p) = min([for (m = motors) norm(m - p)]) - prop_d / 2;

// --------------------------------------------------------------------------------------------
// Step 1: bought parts, simplified

module battery() {
    color("SteelBlue") translate([0, 0, z_bc]) rotate([0, 90, 0]) cylinder(d = bat_d, h = bat_len, center = true);
    color("Silver") for (s = [-1, 1])                                   // nickel tabs down to the pads
        translate([s * (bat_len / 2 + 0.2) - 0.2, -4, pcb_t]) cube([0.4, 8, bat_r]);
}

module motor(m) translate([m[0], m[1], pcb_t]) {
    color("DimGray") for (a = [0, 90]) rotate(a + atan2(m[1], m[0]) + 45)
        translate([-motor_base_d / 2, -2, 0]) cube([motor_base_d, 4, motor_base_t]);    // cross base
    color("Silver") translate([0, 0, motor_base_t]) cylinder(d = motor_bell_d, h = motor_h - motor_base_t);
    color("Silver") cylinder(d = 1.5, h = motor_h + motor_shaft);
}

module prop(m) translate([m[0], m[1], prop_z]) {
    color("Black") cylinder(d = 6, h = 5);
    %cylinder(d = prop_d, h = 1);
}

// Hanging under the arm: header plastic against the PCB, the ESC board on the plastic with its
// parts facing down, the pins passing its edges and soldered to its end pads.
module esc(m) let(u = arm_dir(m), a = atan2(u[1], u[0]), zb = -header_h - esc_board_t) {
    translate(concat(esc_radius * u, 0)) rotate(a) {
        color("RoyalBlue") translate([-esc_l / 2, -esc_w / 2, zb]) cube([esc_l, esc_w, esc_board_t]);
        color("Black") translate([-esc_l / 2 + 2.5, -esc_w / 2 + 1.5, zb - (esc_t - esc_board_t)])
            cube([esc_l - 5, esc_w - 3, esc_t - esc_board_t]);           // FETs and MCU
    }
    for (s = [-1, 1]) translate(concat(esc_row(m, s), -header_h)) rotate(a) color("Black")
        translate([-pitch / 2, -row_n(s) * pitch / 2, 0]) cube([pitch, row_n(s) * pitch, header_h]);
    for (p = esc_pins(m)) translate(concat(p, zb - 1.5)) color("Gold")
        translate([-0.32, -0.32, 0]) cube([0.64, 0.64, -zb + 1.5 + pcb_t + 1.5]);
}

// Parts from KiCad, drawn from their pads: [ref, footprint, side, [[pad, x, y, drill], ...]].
function kc_pad(p, n) = [for (q = p[3]) if (q[0] == n) [q[1], q[2]]][0];
function kc_c(p) = let(xy = [for (q = p[3]) [q[1], q[2]]]) [for (q = xy) 1] * xy / len(xy);   // centroid of the pads
function is_fp(p, s) = len(p[1]) >= len(s) && [for (i = [0:len(s) - 1]) p[1][i]] == [for (i = [0:len(s) - 1]) s[i]];  // footprint name starts with s
// A 1 x n row: centroid and direction from pad 1 to the last pad on the same side (n - 1).
function row_a(p) = let(n = len(p[3]), a = kc_pad(p, "1"), b = kc_pad(p, str(n - 1))) atan2(b[1] - a[1], b[0] - a[0]);
module at_row(p) translate(kc_c(p)) rotate(row_a(p)) children();

// A row of n pins at pitch: plastic body l x w x h from z = 0 up (local x along the row).
module row_body(n, pitch, w, h, c) color(c) translate([-n * pitch / 2, -w / 2, 0]) cube([n * pitch, w, h]);
module row_pins(n, pitch, z0, z1) color("Gold")
    for (k = [0:n - 1]) translate([(k - (n - 1) / 2) * pitch - 0.25, -0.25, z0]) cube([0.5, 0.5, z1 - z0]);

module pico2w(p) let(a = kc_pad(p, "1"), b = kc_pad(p, "20"), u = a - b,
                     c = (a + b + kc_pad(p, "21") + kc_pad(p, "40")) / 4)   // centre of the four corner pins
    translate(concat(c, z_fct)) rotate(atan2(u[1], u[0])) {     // local +x = USB end
        color("ForestGreen") translate([-25.5, -10.5, 0]) cube([51, 21, pico_t]);
        color("Silver") translate([25.5 + 1.3 - pico_usb[0], -pico_usb[1] / 2, pico_t]) cube(concat([pico_usb[0], pico_usb[1]], pico_usb[2]));
        color("DimGray") translate([-12, -7, pico_t]) cube([30, 14, pico_parts]);            // parts envelope
        color("Black") translate([2, -3.5, pico_t + pico_parts - 0.3]) cube([7, 7, 0.4]);    // RP2350
        color("PaleGreen", 0.6) translate([-25.5, -7, pico_t]) cube([9, 14, 0.05]);          // antenna area (keep-out)
    }

module fc_board() color("DarkGreen") translate([0, 0, z_fc]) linear_extrude(kc_fc_t) difference() {
    polygon(kc_fc_outline);
    for (p = kc_fc_parts, q = p[3]) if (q[3] > 0) translate([q[1], q[2]]) circle(d = q[3], $fn = 16);
}

// A chip drawn from its pads: centred on them, long side from pad a towards pad b.
module chip(p, size, a, b, c) let(pa = kc_pad(p, a), pb = kc_pad(p, b), d = pb - pa)
    translate(concat(kc_c(p), z_fc - size[2])) rotate(atan2(d[1], d[0]))
        color(c) translate([-size[0] / 2, -size[1] / 2, 0]) cube(size);

module flight_controller() {                     // its screws and standoffs are in hardware()
    fc_board();
    for (p = kc_fc_parts) {
        if (is_fp(p, "RPi_Pico")) pico2w(p);
        if (is_fp(p, "PinHeader_1x10_P2.00mm") && p[2] == "top") at_row(p) {     // to the frame, pins up
            translate([0, 0, z_fct]) row_body(10, 2, 2, b2b_plastic, "Black");
            row_pins(10, 2, z_fc - 0.4, z_fct + b2b_plastic + b2b_pin);
        }
        if (is_fp(p, "PinHeader_1x10_P2.00mm") && p[2] == "bottom") at_row(p) {  // to the Flow deck, pins down
            translate([0, 0, z_fc - deck_hdr_plastic]) row_body(10, 2, 2, deck_hdr_plastic, "Black");
            row_pins(10, 2, z_fc - deck_gap + 0.3, z_fc);
        }
        if (is_fp(p, "Bosch_LGA-16")) chip(p, bmi088_size, "1", "7", "Black");
        if (is_fp(p, "Bosch_LGA-10")) chip(p, bmp388_size, "4", "9", "Silver");
        if (is_fp(p, "SW_SPST_B3U")) {                                          // SW1 BOOTSEL, pressed from below
            chip(p, b3u_size, "1", "2", "Silver");
            translate(concat(kc_c(p), z_fc - 1.6)) color("DimGray") cylinder(d = 1.5, h = 1.6 - b3u_size[2], $fn = 24);
        }
        for (cs = chip_sizes) {
            if (is_fp(p, str("C_", cs[0]))) chip(p, cs[1], "1", "2", "Tan");
            if (is_fp(p, str("R_", cs[0]))) chip(p, [cs[1][0], cs[1][1], cs[1][2] * 0.6], "1", "2", "DimGray");
        }
        if (is_fp(p, "JST_SH")) let(n = len([for (q = p[3]) if (q[0] != "MP") q]),            // J9 SWD (DNP), FC underside
                                    a = kc_pad(p, "1"), b = kc_pad(p, str(n)), d = b - a, w = n + 2,
                                    m = [for (q = p[3]) if (q[0] == "MP") [q[1], q[2]]], mc = (m[0] + m[1]) / 2,
                                    o = mc - (a + b) / 2, u = o / norm(o))                       // towards the opening
            translate(concat((a + b) / 2 + 1.25 * u, z_fc - sh_h)) rotate(atan2(d[1], d[0]))
                color("Wheat") translate([-w / 2, -4.25 / 2, 0]) cube([w, 4.25, sh_h]);
    }
}

// Frame-side parts placed in KiCad: the FC sockets on the underside, the Pi UART JST-SH on top.
module frame_electronics() for (p = kc_frame_parts) {
    if (is_fp(p, "Bitcraze_FemaleDeck")) at_row(p)
        translate([0, 0, -b2b_sock_h]) row_body(10, 2.05, 2.0, b2b_sock_h, "Black");      // 20.5 x 2.0 x 2.1
    if (is_fp(p, "JST_SH")) let(n = len([for (q = p[3]) if (q[0] != "MP") q]),          // SMxxB-SRSS-TB, side entry
                                a = kc_pad(p, "1"), b = kc_pad(p, str(n)), d = b - a, w = n + 2)
        translate(concat((a + b) / 2, pcb_t)) rotate(atan2(d[1], d[0]))
            color("Wheat") translate([-w / 2, -1.4, 0]) cube([w, 4.25, sh_h]);
}

// Plugged into the FC's deck headers (2 x 1x10, 2.00 mm, fc_deck_rows apart), centred on them.
function deck_c() = let(r = [for (p = kc_fc_parts) if (is_fp(p, "PinHeader_1x10_P2.00mm") && p[2] == "bottom") kc_c(p)])
    (r[0] + r[1]) / 2;
module flow_deck_board() translate(concat(deck_c(), z_deck)) {
    color("DarkSlateGray") translate([-deck_l / 2, -deck_w / 2, 0]) cube([deck_l, deck_w, deck_t]);
    for (j = [-1, 1]) color("Black")                                  // Bitcraze female deck connectors
        translate([-20.5 / 2, j * fc_deck_rows / 2 - 1, deck_t]) cube([20.5, 2, deck_sock_h]);
    translate(concat(pmw_c, 0)) {                                     // PMW3901 + lens, facing down
        color("Black") translate([-3, -3, -deck_sens_h]) cube([6, 6, deck_sens_h]);
        color("DimGray") translate([0, 0, -deck_sens_h - 0.3]) cylinder(d = 3, h = 0.3);
    }
    color("Black") translate(concat(vl53_c - [1.25, 2.45], -deck_sens_h)) cube([2.5, 4.9, deck_sens_h]);   // VL53L1x
    color("Gold") for (k = [-1, 1]) translate(concat(vl53_c + [0, k * 1.1], -deck_sens_h - 0.05)) cube([0.8, 0.8, 0.05], center = true);
}
// The sensors' views down to the ground (for the clearance check): PMW3901 and VL53L1x cones.
module flow_fov() let(c = deck_c(), h = z_sensor - z_foot) {
    translate(concat(c + pmw_c, z_foot)) cylinder(r1 = h * tan(pmw_fov / 2), r2 = 0.01, h = h);
    translate(concat(c + vl53_c, z_foot)) cylinder(r1 = h * tan(vl53_fov / 2), r2 = 0.01, h = h);
}

module pi_zero() translate([0, 0, z_pi_bot]) {
    color("ForestGreen") difference() {
        rbox([pi_l, pi_w], 3, pi_t);
        for (i = [-1, 1], j = [-1, 1]) translate([i * pi_hole_x / 2, j * pi_hole_y / 2, -1])
            cylinder(d = 2.75, h = pi_t + 2);
    }
    translate([0, 0, pi_t]) {
        color("Silver") translate([-6, -6, 0]) cube([12, 12, 1.2]);                     // SoC
        color("Black") translate([pi_l / 2 - 4, -8.5, 0]) cube([4, 17, 1.2]);           // camera connector
        color("Silver") translate([-pi_l / 2 - 1, -6, -pi_t - 1.2]) cube([12, 12, 1.2]); // SD card, underside
        // mini HDMI at 12.4, micro USB at 41.4 and 54 mm from the left (SD) end
        color("Silver") translate([-pi_l / 2 + 12.4 - 5.6, -pi_w / 2 - 0.5, 0]) cube([11.2, 7.5, 3.3]);
        color("Silver") for (x = [41.4, 54]) translate([-pi_l / 2 + x - 3.8, -pi_w / 2 - 1, 0]) cube([7.6, 5.6, 2.6]);
        color("Goldenrod") translate([-25.4, pi_w / 2 - 3.5 - 2.54, -eps]) cube([50.8, 5.08, 0.1]);  // GPIO pads
    }
}

// Local frame of the camera head: flex in the xy plane, lens along +z, the flex leaves at +x.
// With cam_flex_up, +x is the pad's upper edge and the flex runs up and back over the harness
// to the Pi's camera connector; otherwise it leaves at the lower edge and loops up.
cam_flip = cam_flex_up ? 180 : 0;
module at_camera() translate(cam_c) rotate([0, 90 + cam_tilt, 0]) rotate(cam_flip) children();
function cam_local(p) = cam_c + [[cos(90 + cam_tilt), 0, sin(90 + cam_tilt)], [0, 1, 0],
                                 [-sin(90 + cam_tilt), 0, cos(90 + cam_tilt)]]
                              * [cos(cam_flip) * p[0], cos(cam_flip) * p[1], p[2]];

module strip(a, b, w) hull() { translate(a) cube([0.3, w, 0.3], center = true); translate(b) cube([0.3, w, 0.3], center = true); }

module camera() {
    at_camera() {
        color("Orange") translate([-cam_head_l / 2, -cam_w / 2, 0]) cube([cam_head_l, cam_w, 0.3]);
        color("Black") translate([-cam_lens / 2, -cam_lens / 2, 0.3]) cube([cam_lens, cam_lens, cam_lens_h - 1]);
        color("Black") translate([0, 0, cam_lens_h - 0.7]) cylinder(d = cam_lens * 0.75, h = 0.7);
    }
    // the flex, drawn as a loose run from the head to the Pi's camera connector
    exit = cam_local([cam_head_l / 2 + 4, 0, 0]);
    pi_c = [pi_l / 2 - 2, 0, z_pi_top + 0.6];
    top  = max(exit[2], pi_c[2]) + 3;
    color("Orange") {
        strip(cam_local([cam_head_l / 2, 0, 0]), exit, cam_w);
        strip(exit, [exit[0] - 3, 0, top], cam_w);
        strip([exit[0] - 3, 0, top], [pi_c[0] + 6, 0, top], cam_w);
        strip([pi_c[0] + 6, 0, top], pi_c, cam_w);
    }
}

// --------------------------------------------------------------------------------------------
// Step 2a: the PCB frame

module pcb_shape() difference() {
    // closing (grow, then shrink by the same radius) rounds only the inside corners: the arm roots
    offset(r = -arm_fillet) offset(r = arm_fillet) union() {
        rrect([center_l, center_w], corner_r);
        for (m = motors) hull() {
            translate(0.25 * m) circle(d = arm_w);
            translate(m) circle(r = motor_pad_r);
        }
    }
    for (m = motors) translate(m) {
        circle(d = motor_shaft_hole);
        for (a = [0:90:270]) rotate(a + atan2(m[1], m[0]) + 45)
            translate([motor_hole_pcd / 2, 0]) circle(d = motor_hole_d, $fn = 16);
    }
    for (m = motors) for (p = esc_pins(m)) translate(p) circle(d = 1.0, $fn = 12);
    for (i = [-1, 1], j = [-1, 1]) {
        translate([i * crad_hole[0], j * crad_hole[1]]) circle(d = 2.2, $fn = 16);     // cover + FC standoffs
        translate([i * gear_hole[0], j * gear_hole[1]]) circle(d = gear_hole_d, $fn = 16);   // landing-gear skids, M2.5
    }
    for (c = connectors) if (c[2] == "PH") for (p = conn_pins(c)) translate(p) circle(d = ph_hole, $fn = 12);
}

module pcb() {
    color("DarkGreen") linear_extrude(pcb_t) pcb_shape();
    for (c = connectors) connector(c);
    color("Gold") for (s = [-1, 1])                                     // BAT+ / BAT- tab pads
        translate([s * (bat_len / 2 + tab_pad / 2 - 0.5), 0, pcb_t]) cube([tab_pad, 10, 0.05], center = true);
}

// --------------------------------------------------------------------------------------------
// Step 2b: the battery harness, a cover over the soldered cell
//
// The cell is soldered to the frame, so the harness is a cover that lifts straight off it: below
// the cell's widest point its walls are vertical and the rails stand outside the cell, so nothing
// reaches under it. Four M2 screws through the rails hold it (and the landing gear) to the frame.

// Hoop section in (y, z - z_bc): straight walls up to the cell's equator, then a 45-degree roof,
// left open along the top, so it prints upright without a ceiling and vents the cell.
top_slot = 2 * (fit_r * sqrt(2) - (fit_r + 1));
module hoop_inner2d() union() {
    intersection() {
        hull() { circle(fit_r, $fn = 64); translate([0, fit_r * sqrt(2)]) square(0.01, center = true); }
        translate([-50, 0]) square([100, fit_r + 1]);
    }
    translate([-fit_r, -fit_r - 1]) square([2 * fit_r, fit_r + 1 + eps]);
}

module hoop() rotate([90, 0, 90]) linear_extrude(hoop_w, center = true) difference() {
    offset(r = wall) hoop_inner2d();
    hoop_inner2d();
    translate([-top_slot / 2, 0]) square([top_slot, 2 * fit_r]);
}

// Past each end of the cell a closed 45-degree gable ties the two sides together (the slotted
// hoops alone would leave them as separate pieces). It stands over the tab and its pad.
gable_t = 3;
gable_x = bat_len / 2 + 0.6 + gable_t / 2;
module gable_inner2d() polygon([[-fit_r, -fit_r - 1], [-fit_r, 0], [0, fit_r], [fit_r, 0], [fit_r, -fit_r - 1]]);
module gable() rotate([90, 0, 90]) linear_extrude(gable_t, center = true) difference() {
    offset(delta = wall) gable_inner2d();
    gable_inner2d();
}

module cradle() difference() {
    union() {
        for (x = hoop_x) translate([x, 0, z_bc]) hoop();
        for (s = [-1, 1]) translate([s * gable_x, 0, z_bc]) gable();
        for (j = [-1, 1]) {
            translate([-rail_end, j > 0 ? rail_in : -rail_in - rail_w, pcb_t]) cube([2 * rail_end, rail_w, rail_h]);
            for (i = [-1, 1]) translate([i * crad_hole[0], j * crad_hole[1], pcb_t])
                cylinder(d = 6, h = rail_h + 2);                         // screw bosses
            for (i = [-1, 1]) translate([i * pi_hole_x / 2, j * post_y, pcb_t])
                cylinder(d = ins_m25[0] + 2.6, h = post_top - pcb_t);   // Pi posts, an insert in each top
            // block for the camera harness screws, in front of the front post
            translate([pi_hole_x / 2, j > 0 ? post_y - 3 : -post_y - 3, pcb_t])
                cube([rail_end - pi_hole_x / 2, 6, boss_z + 3 - pcb_t]);
        }
    }
    translate([0, 0, z_bc]) rotate([90, 0, 90]) linear_extrude(bat_len + 1, center = true)
        hoop_inner2d();                                                 // the lift-off envelope of the cell
    translate([0, 0, pcb_t - 5]) cube([4 * rail_end, 4 * rail_end, 10], center = true);  // below the PCB top
    for (i = [-1, 1], j = [-1, 1]) {
        translate([i * crad_hole[0], j * crad_hole[1], 0]) cylinder(d = 2.3, h = 20, $fn = 16);   // M2 through
        translate([i * pi_hole_x / 2, j * post_y, post_top - ins_m25[1] - 0.5])
            cylinder(d = ins_m25[2], h = ins_m25[1] + 1, $fn = 20);     // M2.5 insert for the Pi
        translate([i * pi_hole_x / 2, j * post_y, post_top - ins_m25[1] - 2])
            cylinder(d = 2.6, h = 2, $fn = 16);                          // room for the screw tip
    }
    for (j = [-1, 1]) translate([rail_end + eps, j * post_y, boss_z]) rotate([0, -90, 0])
        cylinder(d = ins_m2[2], h = ins_m2[1] + 1.5, $fn = 20);        // M2 insert for the camera harness
}

// --------------------------------------------------------------------------------------------
// Step 2c: the camera harness

module cam_block() difference() {
    translate([rail_end, -(post_y + 3), boss_z - 3]) cube([block_t, 2 * (post_y + 3), 6]);
    for (j = [-1, 1]) translate([rail_end + block_t / 2, j * post_y, boss_z]) rotate([0, 90, 0])
        cylinder(d = 2.3, h = block_t + 2, center = true, $fn = 16);
}

// The pad the head's adhesive back sticks to, 1 mm wider than the head all round. Borders on
// both sides and at the lens end (opposite the flex; the bottom edge when cam_flex_up) locate
// the head; the flex end stays open.
cam_border_h = 1.5;
pad = [cam_head_l + 2, cam_w + 2];
module cam_plate() at_camera() {
    translate([-pad[0] / 2, -pad[1] / 2, -wall]) cube([pad[0], pad[1], wall]);
    translate([-pad[0] / 2, -pad[1] / 2, -eps]) cube([1, pad[1], cam_border_h]);          // lens end
    for (j = [-1, 1]) translate([-pad[0] / 2, j > 0 ? pad[1] / 2 - 1 : -pad[1] / 2, -eps])
        cube([pad[0], 1, cam_border_h]);                                                 // sides
}

module cam_mount() {
    cam_block();
    cam_plate();
    // two webs from the block to the back of the pad, inside the screw heads so a driver reaches them
    web_y = post_y - 3.8 / 2 - 0.8 - 2.5;          // outer edge clear of the head (3.8) by 0.8
    for (j = [-1, 1]) hull() {
        translate([rail_end + block_t - 1, j * (web_y + 1.25) - 1.25, boss_z - 3]) cube([1, 2.5, 6]);
        at_camera() translate([-pad[0] / 2, j * (pad[1] / 2 - 1) - 1, -wall]) cube([pad[0], 2, 0.5]);
    }
}

// --------------------------------------------------------------------------------------------
// Step 2d: the landing gear, two skids under the ends of the centre plate

function leg_top(i, j) = [i * gear_x, j * (gear_y - 1.5), -1.5];
function leg_foot(i, j) = [i * foot_x, j * foot_y, z_foot + leg_r];

module gear_skid(i) difference() {
    union() {
        translate([i * gear_x - gear_bar / 2, -gear_y, -gear_t]) cube([gear_bar, 2 * gear_y, gear_t]);   // beam
        for (j = [-1, 1]) {
            translate([i * gear_hole[0], j * gear_hole[1], -ins_gear[1] - 1.5])
                cylinder(d = ins_gear[0] + 3, h = ins_gear[1] + 1.5 + eps);   // insert boss
            rod(leg_top(i, j), leg_foot(i, j), leg_r);
            translate([i * foot_x, j * foot_y, z_foot]) cylinder(r1 = 3.5, r2 = 0.9 * leg_r, h = 3);
        }
    }
    translate([0, 0, 5]) cube([200, 200, 10], center = true);            // flush with the PCB underside
    for (j = [-1, 1]) translate([i * gear_hole[0], j * gear_hole[1], -ins_gear[1] - 0.5])
        cylinder(d = ins_gear[2], h = ins_gear[1] + 2, $fn = 20);       // M2.5 insert, pressed in from the top
}
module gear() for (i = [-1, 1]) gear_skid(i);

// --------------------------------------------------------------------------------------------
// Step 2e: the prop guard (optional)

g_r0  = prop_d / 2 + guard_gap;                  // band inside
g_r1  = g_r0 + guard_wall;
g_rm  = (g_r0 + g_r1) / 2;
z_gbed = -guard_t;                               // pads, spokes, posts and bridges stand here
z_gb0 = prop_z - guard_below;                    // band bottom between the posts
z_gb1 = prop_z + guard_above;                    // band top
post_w = 2.5;                                    // along the band

function dist_seg(p, a, b) = let(d = b - a, t = max(0, min(1, ((p - a) * d) / (d * d)))) norm(p - (a + t * d));
function xy(p) = [p[0], p[1]];
// Anything a post or the band's lower part would hit: the PCB outline (plus a margin), the
// landing gear legs, the camera harness.
function over_frame(p, m) =
    (abs(p[0]) <= center_l / 2 + m && abs(p[1]) <= center_w / 2 + m)
    || min([for (mm = motors) dist_seg(p, 0.25 * mm, mm)]) <= arm_w / 2 + arm_fillet + m
    || min([for (mm = motors) norm(p - mm)]) <= motor_pad_r + m
    || min([for (i = [-1, 1], j = [-1, 1]) dist_seg(p, xy(leg_top(i, j)), xy(leg_foot(i, j)))]) <= leg_r + 3 + m
    || (p[0] >= rail_end - 1 && abs(p[1]) <= post_y + 3 + m);

function ring_pt(m, a, r) = m + r * [cos(a), sin(a)];
function outward(m) = atan2(m[1], m[0]);
// The band covers guard_cover degrees centred on the outward direction; its open side faces the
// frame centre, and its ends meet the bridges.
function arc_a0(m) = outward(m) - guard_cover / 2;
function arc_a1(m) = outward(m) + guard_cover / 2;
function in_arc(m, a) = adiff(a, outward(m)) <= guard_cover / 2 + 0.01;
// posts: every 360/guard_posts degrees from the outward direction, inside the arc and clear of
// the frame, plus one at each end of the arc; the three spoke ends (outward and +-60 degrees)
// are among them
function guard_post_angles(m) = concat(
    [for (k = [0:guard_posts - 1]) let(a = outward(m) + k * 360 / guard_posts)
        if (in_arc(m, a) && !over_frame(ring_pt(m, a, g_rm), 1.5)) a],
    [for (a = [arc_a0(m), arc_a1(m)]) if (!over_frame(ring_pt(m, a, g_rm), 1.5)) a]);
function adiff(a, b) = abs((a - b + 540) % 360 - 180);

// the band's lower edge at angle a: down to the bed on a post, rising at 45 degrees away from it,
// never lower than z_gb0 where it passes over the frame
function band_low(m, a, posts) = let(
        d = min([for (pa = posts) adiff(a, pa)]) * PI / 180 * g_rm,
        slope = d <= post_w / 2 ? z_gbed : z_gbed + (d - post_w / 2),
        keep = over_frame(ring_pt(m, a, g_rm), 1.5) ? z_gb0 : z_gbed)
    min(z_gb0, max(slope, keep));

module guard_band(m) let(posts = guard_post_angles(m), n = ceil(guard_cover / 2.5)) for (i = [0:n - 1]) {
    a0 = arc_a0(m) + guard_cover * i / n; a1 = arc_a0(m) + guard_cover * (i + 1) / n;
    hull() for (a = [a0, a1], r = [g_r0, g_r1], z = [band_low(m, a, posts), z_gb1])
        translate(concat(ring_pt(m, a, r), z)) cube(0.01, center = true);
}

module guard_pad(m) translate(concat(m, z_gbed)) difference() {
    cylinder(r = motor_pad_r, h = guard_t);
    translate([0, 0, -1]) cylinder(d = motor_shaft_hole, h = guard_t + 2);
    for (a = [0:90:270]) rotate(a + outward(m) + 45) translate([motor_hole_pcd / 2, 0, -1])
        cylinder(d = motor_hole_d, h = guard_t + 2, $fn = 16);
}

module guard_spokes(m) for (s = [-60, 0, 60]) hull() {
    translate(concat(ring_pt(m, outward(m) + s, motor_pad_r - 1), z_gbed)) cylinder(d = spoke_w, h = guard_t, $fn = 12);
    translate(concat(ring_pt(m, outward(m) + s, g_rm), z_gbed)) cylinder(d = spoke_w, h = guard_t, $fn = 12);
}

// Bridges tie the arc ends together on all four sides, so the guard is one closed outline. Each
// is a wall standing on the bed with a window: a pointed one (45-degree roof) on the sides and
// back; at the front a full-width opening under a top beam, which the camera harness passes
// under, with the lens out in front of it.
module guard_bridge(a, b, front = false) let(d = b - a, len = norm(d), ang = atan2(d[1], d[0]), w = len / 2 - 2.5)
    translate(concat(a, 0)) rotate(ang) rotate([90, 0, 0])
        linear_extrude(guard_wall, center = true) difference() {
            translate([0, z_gbed]) square([len, z_gb1 - z_gbed]);
            translate([len / 2, 0]) polygon(front
                ? [[-w, z_gbed - 1], [w, z_gbed - 1], [w, z_gb1 - guard_beam], [-w, z_gb1 - guard_beam]]
                : [[-w, z_gbed - 1], [w, z_gbed - 1], [w, z_gb1 - 2 - w], [0, z_gb1 - 2], [-w, z_gb1 - 2 - w]]);
        }

g_e = L - g_rm;                                          // where the arc ends cross the side lines
module prop_guard_frame() {
    for (m = motors) {
        guard_band(m);
        guard_pad(m);
        guard_spokes(m);
    }
    for (s = [-1, 1]) guard_bridge([-g_e - 0.5, s * L], [g_e + 0.5, s * L]);   // sides
    guard_bridge([-L, -g_e - 0.5], [-L, g_e + 0.5]);                            // back
    guard_bridge([L, -g_e - 0.5], [L, g_e + 0.5], front = true);                // front, over the camera
}

// The camera's view: a pyramid from the lens along its axis, 54 x 41 degrees (OV5647), 150 mm.
module cam_view() let(n = [cos(cam_tilt), 0, -sin(cam_tilt)], up = [sin(cam_tilt), 0, cos(cam_tilt)],
                      o = cam_local([0, 0, cam_lens_h]), D = 150, h = D * tan(27), v = D * tan(20.5))
    hull() {
        translate(o) cube(0.1, center = true);
        for (i = [-1, 1], j = [-1, 1]) translate(o + D * n + i * h * [0, 1, 0] + j * v * up) cube(0.1, center = true);
    }

// --------------------------------------------------------------------------------------------
// Step 2f: hardware
//
// Each screw is the longest standard length that still ends inside its insert (or nut), and at
// least 1.5 mm past the parts it clamps.

std_len = [3, 4, 5, 6, 8, 10, 12, 14, 16, 20];
function pick(lo, hi) = let(ok = [for (l = std_len) if (l >= lo && l <= hi) l])
    assert(len(ok) > 0, str("no standard screw between ", lo, " and ", hi, " mm")) ok[len(ok) - 1];
function pick_short(lo, hi) = let(ok = [for (l = std_len) if (l >= lo && l <= hi) l])
    assert(len(ok) > 0, str("no standard screw between ", lo, " and ", hi, " mm")) ok[0];

cover_head = pcb_t + rail_h + 2;                  // top of the cover's screw bosses
// The FC standoff is threaded through and takes a screw from each end, so the two share its length:
// the FC screw is the shortest with >= 1.2 mm of thread, the cover screw gets the rest (0.2 mm gap).
len_fc     = pick(kc_fc_t + 1.2, kc_fc_t + fc_sto / 2);                       // M2: FC into its standoff, from below
len_cover  = pick(cover_head + 1.5, cover_head + fc_sto - (len_fc - kc_fc_t) - 0.2);  // M2: cover + PCB into the standoff
len_gear   = pick(pcb_t + 1.5, pcb_t + ins_gear[1] - 0.3);                     // M2.5: from the frame top into a skid insert
len_pi     = pick(pi_t + 1.5, pi_t + ins_m25[1] - 0.3);                   // M2.5: Pi into its post insert
len_cam    = pick(block_t + 1.5, block_t + ins_m2[1] - 0.3);              // M2: camera harness into cover
len_motor  = pick(pcb_t + 1, pcb_t + motor_thread);                       // M2: from under the frame
len_motor_g = pick(guard_t + pcb_t + 1, guard_t + pcb_t + motor_thread);  // the same through the guard's pads
len_motor_used = prop_guard ? len_motor_g : len_motor;

// Masses from the geometry: shank (x0.85 for the thread) + head (x0.8 for the socket).
STEEL = 7.85e-3; BRASS = 8.5e-3; NYLON = 1.14e-3;   // g/mm^3
function screw_g(d, l, dk, k, rho) = (PI * d * d / 4 * l * 0.85 + PI * dk * dk / 4 * k * 0.8) * rho;
function insert_g(ins, d) = PI * (ins[0] * ins[0] - d * d) / 4 * ins[1] * BRASS;
function nut_g(s, m, d, rho) = (0.866 * s * s - PI * d * d / 4) * m * rho;
function tube_g(od, id, l, rho) = PI * (od * od - id * id) / 4 * l * rho;
function standoff_g(l, male, rho, af = 5, d = 2.5) = (0.866 * af * af - PI * d * d / 4) * l * rho + PI * d * d / 4 * male * 0.85 * rho;
COPPER = 8.96e-3; PVC = 1.4e-3; PA66 = 1.14e-3;
// cable: n wires of copper area a (mm^2) and outside diameter od, length l, plus a plug at each end
function cable_g(n, a, od, l, plug) = n * l * (a * COPPER + (PI * od * od / 4 - a) * PVC) + 2 * plug;
function header_g(c) = let(s = conn_size(c)) s[0] * s[1] * s[2] * 0.4 * PA66 + c[3] * 0.64 * 0.64 * (s[2] + 3.4) * BRASS;
cable_len = 60;   // mm, each connector's lead

// [item, qty, g each, where]
hardware_list = [
    [str("M2 x ", len_cover, " socket head screw, steel"), 4, screw_g(2, len_cover, 3.8, 2, STEEL), "battery cover + PCB, into the FC standoffs"],
    [str("M2.5 x ", len_gear, " socket head screw, steel"), 4, screw_g(2.5, len_gear, 4.5, 2.5, STEEL), "landing-gear skids, from the frame top"],
    ["M2.5 heat-set insert, brass", 4, insert_g(ins_gear, 2.5), "landing-gear skid bosses"],
    [str("M2.5 x ", len_pi, " socket head screw, steel"), 4, screw_g(2.5, len_pi, 4.5, 2.5, STEEL), "Pi Zero into the cover posts"],
    ["M2.5 heat-set insert, brass", 4, insert_g(ins_m25, 2.5), "cover posts"],
    [str("M2 x ", len_cam, " socket head screw, steel"), 2, screw_g(2, len_cam, 3.8, 2, STEEL), "camera harness to the cover"],
    ["M2 heat-set insert, brass", 2, insert_g(ins_m2, 2), "cover front blocks"],
    [str("M2 x ", len_motor, " screw, steel (check against the motor's own)"), 16, screw_g(2, len_motor, 3.8, 1.5, STEEL), "motors, from under the frame (no guard)"],
    [str("M2 x ", fc_sto, " standoff, female-female, nylon, ", sto_af, " mm hex"), 4, standoff_g(fc_sto, 0, NYLON, sto_af, 2), "FC module, under the frame"],
    [str("M2 x ", len_fc, " socket head screw, steel"), 4, screw_g(2, len_fc, 3.8, 2, STEEL), "FC module into the standoffs, from below"],
    ["Pin header 2.00 mm male 1x10, through-hole", 2, 10 * (0.5 * 0.5 * (b2b_plastic + kc_fc_t + 1.5 + fc_standoff - 0.7) * BRASS) + 20 * 2 * b2b_plastic * PA66,
        "FC module top (J1, J2)"],
    ["Socket 2.00 mm female 1x10, SMD", 2, 10 * 0.12 + 20 * 2.2 * (fc_standoff - b2b_plastic) * 0.5 * PA66, "frame underside (J5, J6)"],
    ["Pin header 2.54 mm, per pin", esc_pins_in * 4 + esc_pins_out * 4,
        (0.64 * 0.64 * (header_h + esc_board_t + pcb_t + 4.5) * BRASS + pitch * pitch * header_h * 1.3e-3), "ESCs"],
    each [for (c = connectors) [str(c[0], ": JST ", c[2], " ", c[3], "-pin header (", c[6], ")"), 1, header_g(c),
                                c[1] == "top" ? "frame top" : "frame underside"]],
    each [for (c = connectors) [str(c[0], " lead, ", cable_len, " mm, ", c[3], " x ", c[2] == "PH" ? "26" : "28", " AWG"), 1,
                                c[2] == "PH" ? cable_g(c[3], 0.128, 0.9, cable_len, 0.08) : cable_g(c[3], 0.081, 0.7, cable_len, 0.04),
                                "to the Pi's GPIO"]]
];

module screw(d, l, dk, k, c = "DimGray") color(c) {             // head on z = 0, shank down -z
    cylinder(d = dk, h = k, $fn = 20);
    translate([0, 0, -l]) cylinder(d = d, h = l, $fn = 12);
}
module standoff(l, male, af = 5, d = 2.5) color("WhiteSmoke") {  // hex body from z = 0 up, male stud down
    difference() { cylinder(d = af / cos(30), h = l, $fn = 6); if (male == 0) translate([0, 0, -1]) cylinder(d = d, h = l + 2, $fn = 12); }
    if (male > 0) translate([0, 0, -male]) cylinder(d = d, h = male, $fn = 12);
}
module insert(ins) color("Goldenrod") translate([0, 0, -ins[1]]) difference() {
    cylinder(d = ins[0], h = ins[1], $fn = 20);
    translate([0, 0, -1]) cylinder(d = ins[0] - 1.2, h = ins[1] + 2, $fn = 16);
}

module hardware() {
    for (i = [-1, 1], j = [-1, 1]) {
        translate([i * crad_hole[0], j * crad_hole[1], 0]) {     // one bolt stack: cover, frame, standoff, FC
            translate([0, 0, cover_head]) screw(2, len_cover, 3.8, 2);
            translate([0, 0, -fc_sto]) standoff(fc_sto, 0, sto_af, 2);
            translate([0, 0, z_fc]) rotate([180, 0, 0]) screw(2, len_fc, 3.8, 2);
        }
        translate([i * gear_hole[0], j * gear_hole[1], 0]) {     // landing-gear skid: screw from the top into its insert
            translate([0, 0, pcb_t]) screw(2.5, len_gear, 4.5, 2.5);
            insert(ins_gear);
        }
        translate([i * pi_hole_x / 2, j * post_y, 0]) {
            translate([0, 0, z_pi_top]) screw(2.5, len_pi, 4.5, 2.5);
            translate([0, 0, post_top]) insert(ins_m25);
        }
    }
    for (j = [-1, 1]) translate([0, j * post_y, boss_z]) {
        translate([rail_end + block_t, 0, 0]) rotate([0, 90, 0]) screw(2, len_cam, 3.8, 2);   // shank along -x
        translate([rail_end, 0, 0]) rotate([0, 90, 0]) insert(ins_m2);
    }
    for (m = motors, a = [0:90:270]) let(r = a + atan2(m[1], m[0]) + 45)
        translate([m[0] + cos(r) * motor_hole_pcd / 2, m[1] + sin(r) * motor_hole_pcd / 2, 0])
            translate([0, 0, prop_guard ? -guard_t : 0]) rotate([180, 0, 0]) screw(2, len_motor_used, 3.8, 1.5);
}

// --------------------------------------------------------------------------------------------
// Print layout: harness on its rails, cam mount on its block, gear upside down on its frame

module print_layout(which = "all") {
    if (which == "all" || which == "cradle") translate([0, 0, -pcb_t]) cradle();
    if (which == "all" || which == "cam_mount") translate([0, 50, -rail_end]) rotate([0, -90, 0]) cam_mount();
    if (which == "all" || which == "gear") translate([0, -75, 0]) rotate([180, 0, 0]) gear();
}

// --------------------------------------------------------------------------------------------
// Summary

prop_pi  = min([for (i = [-1, 1], j = [-1, 1]) prop_clear([i * pi_l / 2, j * pi_w / 2])]);
prop_cam = min([for (d = [-1, 1], j = [-1, 1]) prop_clear([cam_c[0] + d * (cam_head_l / 2 + 1) * sin(cam_tilt), j * (post_y + 3)])]);
echo(str("1S Pi Zero: wheelbase ", wheelbase, " mm, motors at +-", round(L * 10) / 10,
         ", prop gap to neighbour ", round((wheelbase / sqrt(2) - prop_d) * 10) / 10,
         " mm; in plan the prop tips clear the Pi by ", round(prop_pi * 10) / 10,
         " mm and the camera harness by ", round(prop_cam * 10) / 10, " mm"));
echo(str("  cell axis z ", z_bc, " (on the PCB), Pi board ", round(z_pi_bot * 10) / 10, "..", round(z_pi_top * 10) / 10,
         ", FC module ", z_fc, "..", z_fct, ", Flow deck sensor ", z_sensor, ", feet at z ", round(z_foot * 10) / 10,
         ", overall height ", round((z_pi_top + 3 - z_foot) * 10) / 10, " mm; camera at ", cam_tilt, " deg"));
echo(str("  hardware: M2 x ", len_cover, " cover, M2.5 x ", len_pi, " Pi, M2 x ", len_cam, " camera, M2 x ",
         len_motor, " motors, M2.5 x ", len_gear, " landing gear; FC module on the cover screws: M2 x ", fc_sto,
         " standoffs + M2 x ", len_fc, " from below; weights in 1S_PiZero_BOM.md"));
if (echo_bom) for (h = hardware_list) echo(str("BOM|", h[0], "|", h[1], "|", h[2], "|", h[3]));
// With the optional prop guard, the motor screws get longer: listed as the difference.
guard_hw = [[str("M2 x ", len_motor_g, " motor screws instead of M2 x ", len_motor, " (difference)"), 16,
             screw_g(2, len_motor_g, 3.8, 1.5, STEEL) - screw_g(2, len_motor, 3.8, 1.5, STEEL), "through the guard's pads"]];
if (echo_bom) for (h = guard_hw) echo(str("BOMOPT|", h[0], "|", h[1], "|", h[2], "|", h[3]));
esc_seat = pitch / 2 - pin_gap - 0.32;                                   // ESC edge resting on the plastic
esc_gear = (esc_radius - row_off - pitch / 2 - esc_pins_in * pitch / 2) / sqrt(2) - gear_y;  // inner header to gear frame
echo(str("  ESC ", esc_l, " x ", esc_w, " on ", esc_pins_in, "+", esc_pins_out, " pin headers, rows ",
         round(2 * row_off * 100) / 100, " mm apart; each end rests ", round(esc_seat * 100) / 100,
         " mm on the plastic; inner header clears the landing gear by ", round(esc_gear * 10) / 10, " mm"));
assert(boss_z + 3 < post_top - 1, "camera blocks would cover the Pi post inserts: lower boss_z");
assert(esc_seat > 0.3, "ESC barely rests on the header plastic: reduce pin_gap");
assert(esc_gear > 0.5, "inner ESC header hits the landing gear: increase esc_radius");
assert(prop_pi > 0, "props overlap the Pi in plan: increase wheelbase");
assert(prop_cam > 0, "props overlap the camera harness in plan: increase wheelbase or reduce cam_reach");

// --------------------------------------------------------------------------------------------
// Part selector

if (part == "assembly") {
    color("DarkOrange") cradle();
    color("SlateGray") cam_mount();
    color("SlateGray") gear();
    if (prop_guard) color("DimGray") prop_guard_frame();
    pcb();
    if (show_hardware) hardware();
    for (m = motors) motor(m);
    if (show_props) for (m = motors) prop(m);
    if (show_electronics) {
        battery();
        for (m = motors) esc(m);
        flight_controller();
        frame_electronics();
        if (flow_deck) flow_deck_board();
        pi_zero();
        camera();
    }
}
if (part == "pcb")         pcb();
// Section through the front-left bolt stack (cut at the hole, looking from +y): cover, frame,
// standoff, FC module, screws, and the landing-gear skid behind; for checking the stack heights
module stack_cut() intersection() { children(); translate([0, crad_hole[1], -60]) cube([120, 60, 120]); }
if (part == "stack_section") {
    stack_cut() color("DarkOrange") cradle();
    stack_cut() pcb();
    stack_cut() color("SlateGray") gear();
    stack_cut() hardware();
    color("DarkGreen") render() stack_cut() fc_board();   // meshed: OpenCSG drops this cut in preview
    stack_cut() frame_electronics();
}
if (part == "fc") {                              // the FC module alone (Flow deck with flow_deck=true)
    flight_controller(); if (flow_deck) flow_deck_board();
}
if (part == "electronics") {                     // the two boards and their parts, for review
    pcb(); frame_electronics(); flight_controller(); if (flow_deck) flow_deck_board();
    for (m = motors) esc(m);
}
if (part == "pcb_outline") pcb_shape();
if (part == "cradle")      cradle();
if (part == "cam_mount")   cam_mount();
if (part == "gear")        gear();
if (part == "guard")       prop_guard_frame();
// for the verify script: what the guard shares with one other body (must be empty)
if (part == "guard_clash") intersection() {
    prop_guard_frame();
    if (clash == "pcb") pcb();
    if (clash == "cradle") cradle();
    if (clash == "gear") gear();
    if (clash == "cam_mount") union() { cam_mount(); camera(); }
    if (clash == "motors") for (m = motors) motor(m);
    if (clash == "props") for (m = motors) translate(concat(m, prop_z - 0.5)) cylinder(d = prop_d, h = 3.5);
    if (clash == "escs") for (m = motors) esc(m);
    if (clash == "fc") union() { flight_controller(); frame_electronics(); flow_deck_board(); }
    if (clash == "pi") pi_zero();
    if (clash == "cam_view") cam_view();
}
// for the verify script: what the FC stack (module, its sockets, the Flow deck) shares with one
// other body (must be empty)
// for the verify script: what lies in the Flow deck sensors' view down to the ground (must be empty)
if (part == "fov_clash") intersection() {
    flow_fov();
    union() { gear(); for (m = motors) esc(m); hardware(); flight_controller(); prop_guard_frame(); }
}
if (part == "fc_clash") intersection() {
    union() { flight_controller(); frame_electronics(); if (flow_deck) flow_deck_board(); }
    if (clash == "pcb") linear_extrude(pcb_t) pcb_shape();
    if (clash == "gear") gear();
    if (clash == "escs") for (m = motors) esc(m);
    if (clash == "hardware") hardware();
}
if (part == "guard_print") translate([0, 0, -z_gbed]) prop_guard_frame();   // upright, pads on the bed
if (part == "print")       print_layout();
if (part == "cradle_top") projection(cut = true) translate([0, 0, 1 - post_top]) cradle();  // for the verify script
if (part == "cradle_slice") projection(cut = true) translate([0, 0, -slice_z]) cradle();
if (echo_dims) for (d = [["pi_l", pi_l], ["pi_w", pi_w], ["pi_hole_x", pi_hole_x], ["pi_hole_y", pi_hole_y],
                         ["fc_l", fc_size[0]], ["fc_w", fc_size[1]], ["fc_deck_rows", fc_deck_rows],
                         ["motor_bell_d", motor_bell_d], ["motor_h", motor_h], ["motor_base_t", motor_base_t],
                         ["motor_shaft", motor_shaft], ["esc_l", esc_l], ["esc_w", esc_w], ["esc_t", esc_t],
                         ["bat_d", bat_d], ["bat_len", bat_len], ["cam_w", cam_w]])
    echo(str("DIM ", d[0], " ", d[1]));
if (part == "cradle_print")    print_layout("cradle");
if (part == "cam_mount_print") print_layout("cam_mount");
if (part == "gear_print")      print_layout("gear");
