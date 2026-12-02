/* Cdaprod daughterboard V010 | millimeters | parametric fit-test
   X=0 USB end, X=M01 UART end; PCB bottom Z=0.
   Only M01..M05 are measured. All other dimensions are editable provisional defaults.
   part: inspection, assembly, exploded, bottom, lid, electronics, pcb, upper, uart, fit_coupon
*/
M01=45; // measured carrier PCB length
M02=25; // measured carrier PCB width
M03=1.6; // measured PCB thickness
M04=16; // measured maximum height ABOVE carrier top
M05=4; // measured maximum protrusion BELOW carrier bottom
M06=undef; // USB connector dimensions / registration (pending)
M07=undef; // UART housing geometry / edge position (pending)
M08=undef; // header pitch and insertion (pending)
M09=15; // reference shifter PCB length: 7Semi BO-10175, NOT measured physical module
M10=undef; // Doesbot R04 mating geometry (pending)

part="inspection";
// V010: optional real STEP-derived reference meshes (preview only).
show_real_xiao=false;
show_real_uart=false;

$fn=24;
// Editable mechanical parameters, provisional until measured/printed
wall=1.8; floor_t=1.6; roof_t=1.8;
pcb_xy_clear=0.50; electronics_top_clear=0.50;
under_clear=0.55; support_inset=1.0; support_width=2.8;
fit_gap=0.25; snap_interference=0.30;
snap_beam_width=5.0; snap_beam_t=0.95; snap_beam_length=4.0;
snap_hook_height=0.75; snap_hook_depth=0.45;
snap_x_inset=11.0;
// Top of shell follows measured M04; lid split is deliberately high to shorten lid.
cap_inside_depth=3.5;
// UART 4-pin housing and pin position: dimensions are PROVISIONAL
header_pitch=2.54; uart_end_gap=2.8; uart_side_gap=2.2;
header_body_x=2.54; header_body_y=4*header_pitch;
header_body_height=2.4; header_fit_gap=0.18;
pin_d=0.65; pin_drop=8.0; // PROVISIONAL: must exceed floor depth to expose pins
// USB connector dimensions and placement: PROVISIONAL, edge referenced
usb_width=9.4; usb_height=3.4; usb_opening_xy_gap=0.45;
usb_opening_z_gap=0.45; usb_overhang=1.0;
usb_end_recess=0.0; usb_center_y=M02/2;
// Upper board reference geometry: provisional, shared mounting elevation
xiao_len=21.0; xiao_width=18.0; xiao_pcb_t=1.0;
xiao_usb_edge_gap=3.0; xiao_y_edge_gap=(M02-xiao_width)/2;
shifter_len=M09; shifter_width=13.0; shifter_pcb_t=1.0;
shifter_component_h=2.58; // 7Semi reference total height, verify physical assembly
shifter_uart_overlap=1.0; shifter_y_edge_gap=1.0;
module_z=M03+9.0; socket_height=5.0; socket_width=2.0;
// Layout calculated from edge gaps, never ask for Cartesian component centers
uart_x=M01-uart_end_gap-header_body_x/2;
uart_y=uart_side_gap+header_body_y/2;
shifter_x=uart_x-shifter_len+shifter_uart_overlap;
shifter_y=uart_side_gap;
xiao_x=xiao_usb_edge_gap;
xiao_y=xiao_y_edge_gap;
usb_x=xiao_x-usb_overhang;
usb_z=module_z+xiao_pcb_t;
// Shell and vertical stations
outer_x=M01+2*(wall+pcb_xy_clear);
outer_y=M02+2*(wall+pcb_xy_clear);
ox=-wall-pcb_xy_clear; oy=-wall-pcb_xy_clear;
bottom_z=-M05-under_clear-floor_t;
top_z=M03+M04+electronics_top_clear+roof_t;
split_z=top_z-roof_t-cap_inside_depth;
pcb_support_h=M05+under_clear;
// UART opening: housing four-side registration, pins pass through it
uart_slot_x=header_body_x+2*header_fit_gap;
uart_slot_y=header_body_y+2*header_fit_gap;
// USB cut is applied to BOTH shells so it remains valid if split moves
usb_hole_y=usb_center_y-usb_width/2-usb_opening_xy_gap;
usb_hole_z=usb_z-usb_opening_z_gap;
usb_hole_w=usb_width+2*usb_opening_xy_gap;
usb_hole_h=usb_height+2*usb_opening_z_gap;
assert(M01>0 && M02>0 && M03>0 && M04>0 && M05>=0);
assert(split_z>module_z+xiao_pcb_t,"Raise split or reduce module elevation");
assert(split_z<top_z-roof_t,"Cap must have positive cavity depth");
assert(snap_beam_length>snap_hook_height+0.5);
assert(snap_x_inset>snap_beam_width && snap_x_inset<M01/2);
assert(uart_x-header_body_x/2>0 && uart_x+header_body_x/2<M01);
assert(uart_y-header_body_y/2>0 && uart_y+header_body_y/2<M02);
assert(shifter_x>xiao_x+xiao_len,"ESP and shifter must not collide in XY");
assert(pin_drop> -bottom_z+0.5,"UART pins must protrude at least 0.5 mm below enclosure bottom");

module pcb(){ color([0.05,0.45,0.22]) cube([M01,M02,M03]); }
module uart_reference(){
  color([0.1,0.1,0.12]) translate([uart_x-header_body_x/2,uart_y-header_body_y/2,-header_body_height])
    cube([header_body_x,header_body_y,header_body_height]);
  for(i=[0:3]) color([0.95,0.68,0.16]) translate([uart_x,uart_y-header_body_y/2+header_pitch/2+i*header_pitch,-pin_drop])
    cylinder(d=pin_d,h=pin_drop+M03+1.0);
}
module upper_reference(){
  color([0.08,0.14,0.22]) translate([xiao_x,xiao_y,module_z]) cube([xiao_len,xiao_width,xiao_pcb_t]);
  color([0.08,0.30,0.77]) translate([shifter_x,shifter_y,module_z]) cube([shifter_len,shifter_width,shifter_pcb_t]);
  // BSS138 level-shifter SMD component envelope: provisional approximation,
  // NOT the manufacturer STEP geometry. Keeps exact manufacturer envelope editable.
  color([0.11,0.18,0.22])
    translate([shifter_x+1.0,shifter_y+1.0,module_z+shifter_pcb_t])
      cube([shifter_len-2.0,shifter_width-2.0,max(0.1,shifter_component_h-shifter_pcb_t)]);
  // Correct ESP header orientation: two longitudinal rows parallel to X.
  for(y=[xiao_y,xiao_y+xiao_width-socket_width])
    color([0.12,0.12,0.15]) translate([xiao_x+1,y,module_z-socket_height])
      cube([xiao_len-2,socket_width,socket_height]);
  for(y=[shifter_y,shifter_y+shifter_width-socket_width])
    color([0.12,0.12,0.15]) translate([shifter_x+1,y,module_z-socket_height])
      cube([shifter_len-2,socket_width,socket_height]);
  // USB-C opening referenced to the metal connector envelope
  color([0.72,0.77,0.81]) translate([usb_x,usb_center_y-usb_width/2,usb_z])
    cube([7,usb_width,usb_height]);
  // Four shifter connections share UART pin centers (no independent positioning)
  for(i=[0:3]) color([0.9,0.7,0.20])
    translate([uart_x,uart_y-header_body_y/2+header_pitch/2+i*header_pitch,M03])
      cylinder(d=pin_d,h=max(0.1,module_z-M03));
}
// Exact KiCad reference meshes. Placement is edge-referenced but PROVISIONAL.
// XIAO STEP has board in local X/Z plane and thickness in local Y.
module xiao_step_reference(){
  color([0.36,0.43,0.50])
    translate([xiao_x+8.674, xiao_y+2.779, module_z+0.25])
      rotate([90,0,0]) import("models/xiao_esp32s3.stl",convexity=10);
}
module uart_step_reference(){
  // KiCad model: 1x04 vertical; aligned with four Y-axis pin centers.
  color([0.72,0.58,0.23])
    translate([uart_x,uart_y+header_body_y/2-header_pitch/2,-3])
      import("models/uart_male.stl",convexity=10);
}
module electronics(){
  pcb();
  if(show_real_uart) uart_step_reference(); else uart_reference();
  upper_reference();
  if(show_real_xiao) xiao_step_reference();
}
module reference_models(){
  translate([0,0,0]) xiao_step_reference();
  translate([0,0,0]) uart_step_reference();
}

module usb_cut(){
  translate([ox-0.1,usb_hole_y,usb_hole_z])
    cube([wall+pcb_xy_clear+max(usb_x,0)+1.0,usb_hole_w,usb_hole_h]);
}
module uart_cut(){
  translate([uart_x-uart_slot_x/2,uart_y-uart_slot_y/2,bottom_z-0.2])
    cube([uart_slot_x,uart_slot_y,floor_t+0.4]);
}
// Latches: cantilever tongues descend from lid into rectangular windows
// in bottom SIDE walls. No interference with UART or USB end walls.
module latch_beams(){
  for(x=[snap_x_inset,M01-snap_x_inset]) for(side=[0:1]) {
    yy=side==0 ? oy+wall+fit_gap : oy+outer_y-wall-fit_gap-snap_beam_t;
    translate([x-snap_beam_width/2,yy,split_z-snap_beam_length])
      cube([snap_beam_width,snap_beam_t,snap_beam_length+0.4]);
    // outward hook on free end, snaps into matching wall window
    hy=side==0 ? yy-snap_hook_depth : yy+snap_beam_t;
    translate([x-snap_beam_width/2,hy,split_z-snap_beam_length])
      cube([snap_beam_width,snap_hook_depth,snap_hook_height]);
  }
}
module latch_windows(){
  for(x=[snap_x_inset,M01-snap_x_inset]) for(side=[0:1]) {
    yy=side==0 ? oy-0.1 : oy+outer_y-wall-0.1;
    translate([x-snap_beam_width/2-fit_gap,yy,split_z-snap_beam_length-fit_gap])
      cube([snap_beam_width+2*fit_gap,wall+0.2,snap_hook_height+2*fit_gap]);
  }
}
module latch_clearance_channels(){
  for(x=[snap_x_inset,M01-snap_x_inset]) for(side=[0:1]) {
    yy=side==0 ? oy+wall-0.05 : oy+outer_y-wall-snap_beam_t-2*fit_gap+0.05;
    translate([x-snap_beam_width/2-fit_gap,yy,split_z-snap_beam_length-0.05])
      cube([snap_beam_width+2*fit_gap,snap_beam_t+2*fit_gap,snap_beam_length+0.15]);
  }
}
module bottom(){
  difference(){
    translate([ox,oy,bottom_z]) cube([outer_x,outer_y,split_z-bottom_z]);
    translate([-pcb_xy_clear,-pcb_xy_clear,bottom_z+floor_t])
      cube([M01+2*pcb_xy_clear,M02+2*pcb_xy_clear,split_z-bottom_z+0.2]);
    uart_cut(); usb_cut(); latch_windows(); latch_clearance_channels();
  }
  // PCB seats at Z=0 on integral pads. Lower cavity provides M05 clearance.
  for(x=[support_inset,M01-support_inset-support_width])
    for(y=[support_inset,M02-support_inset-support_width])
      translate([x,y,bottom_z+floor_t]) cube([support_width,support_width,pcb_support_h]);
}
module lid(){
  difference(){
    union(){
      difference(){
        translate([ox,oy,split_z]) cube([outer_x,outer_y,top_z-split_z]);
        translate([-pcb_xy_clear,-pcb_xy_clear,split_z-0.1])
          cube([M01+2*pcb_xy_clear,M02+2*pcb_xy_clear,top_z-roof_t-split_z+0.1]);
      }
      latch_beams();
    }
    usb_cut();
  }
}
module pin_fit_check(){
  // Exposed pin tips and four-sided slot, isolated for visual inspection.
  intersection(){
    union(){ bottom(); uart_reference(); }
    translate([uart_x-7,uart_y-header_body_y/2-5,bottom_z-3])
      cube([14,header_body_y+10,9]);
  }
}
module fit_coupon(){
  // Small printable sample: UART slot with header reference for fit calibration
  difference(){
    translate([uart_x-5,uart_y-header_body_y/2-4,bottom_z])
      cube([10,header_body_y+8,floor_t+2]);
    uart_cut();
  }
}
if(part=="reference_models") reference_models();
else if(part=="electronics") electronics();
else if(part=="pcb") pcb();
else if(part=="upper") upper_reference();
else if(part=="uart") uart_reference();
else if(part=="inspection"){
  // Default: show PCB + modules clearly, without lid obscuring them.
  %bottom();
  electronics();
  translate([0,0,14]) %lid();
}
else if(part=="bottom") color([0.28,0.33,0.40]) bottom();
else if(part=="lid") color([0.43,0.49,0.56]) lid();
else if(part=="fit_coupon") fit_coupon();
else if(part=="pin_fit_check") pin_fit_check();
else if(part=="assembly"){
  color([0.28,0.33,0.40,0.60]) bottom();
  color([0.43,0.49,0.56,0.38]) lid(); electronics();
}
else if(part=="exploded"){
  color([0.28,0.33,0.40]) bottom(); electronics();
  translate([0,0,13]) color([0.43,0.49,0.56,0.75]) lid();
}
else assert(false,str("Unknown part: ",part));
