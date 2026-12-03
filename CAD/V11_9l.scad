// TOPAS V11.9l | reduced adapter, meter z=0, camera z=40.75.
// No external wiring or component supports.
$fn=160;
part="adapter";
module xz(p,w){rotate([90,0,0])linear_extrude(height=w,center=true,convexity=10)polygon(p);}
module yz(p,x0,x1){translate([x0,0,0])rotate([0,90,0])linear_extrude(height=x1-x0,convexity=10)polygon([for(q=p)[-q[1],q[0]]]);}
module sector(p,a,b){rotate([0,0,a])rotate_extrude(angle=b-a,$fn=360,convexity=10)polygon(p);}
module original(){import("TOPAS_V10_Adapter_30mm(1).stl",convexity=10);}
module collar(){rotate_extrude($fn=720)polygon([[37.6,0],[38,0],[38,8.42],[36.94,8.42],[37.15,8],[37.15,.7]]);}
module two(){for(a=[0,180])rotate([0,0,a])children();}
// Normal build direction: bottom ramp grows by at most 1 mm per mm in X.
module light_body(){xz([[36.9,8.0],[37.0,8.0],[48.3,19.6],[48.3,25.9],[35.4,38.2],[32.5,38.2],[32.5,12.4]],17.5);}
// Original reflector slope approximately 42.5 deg, upper inside surface faces LED.
// Opening on bore side retains original unobstructed ray path; side walls provide the guides.
// Single planar full-width floor; only the outer short guide retains the confirmed pass profile.
module light_void(){
 // Full-width upper opening, side pockets closed below the guide.
 xz([[31.5,19.35],[44.70,19.35],[44.70,23.1],[46.4,23.1],[46.4,25.0],[33.4,36.9],[31.5,36.9]],13.0);
 // Inner cable recess omitted.
}
// Confirmed gauge 3: 0.3 mm clearance per side.
// Actual flange perimeter from the 10.30 mm carrier STL at x=49.7.
// The rectangular flange seats against the matching recessed shoulder.
// Matching frame; ramp rises from build plate and keeps all changes outside the bore.
// Top face stops at 49.45, leaving the carrier flange projecting 0.35 for removal.
module flange_frame(){intersection(){
 xz([[37.66,0],[38.1,0],[49.45,12.0],[49.45,26.35],[46.4,29.4],[36.9,29.4],[36.9,8],[37.66,.7]],17.5);
 // Wide lower ramp, narrower upper head; outer cheeks support the rectangular seat.
 yz([[-8.75,0],[8.75,0],[8.75,26.35],[-8.75,26.35]],36.9,49.46);
}}
// Profiles read from third opening of printed pass gauge.
pass_core=[[-6.5,19.35],[6.5,19.35],[6.5,24.95],[-6.5,24.95]];
pass_front=[[-7.45,11.55],[-7.45,24.95],[7.45,24.95],[7.45,11.55]];
module flange_recess(){yz(pass_front,48.12,55);}
module carrier_slot(){yz(pass_core,35.55,55);}
module solder_void(){translate([44.65,-3.3,12.0])cube([10.9,6.6,12.95]);}

// Sketch: fill re-entrant corner at light pocket / cylindrical wall with straight transition.
module transition(){intersection(){
  union(){for(i=[-1,1])scale([1,i,1])linear_extrude(height=29.4)polygon([[32.7,7.8],[40,7.8],[40,8.75],[35.0,11.5],[32.7,11.5]]);}
  xz([[32.5,8.0],[37.0,8.0],[48.3,19.6],[48.3,25.9],[35.4,38.2],[32.5,38.2]],30);
}}
module adapter(){difference(){
 union(){original();collar();difference(){union(){two(){light_body();flange_frame();}}rotate_extrude($fn=720)polygon([[0,0],[37.15,0],[37.15,8],[34.01,11.35],[34.01,38.35],[0,38.35]]);}}
 two(){light_void();carrier_slot();flange_recess();}


 }}
module carrier(){
 difference(){
 union(){translate([35.8,-6.2,19.65]) cube([13,12.4,5]);
 yz([[-7.15,11.85],[7.15,11.85],[7.15,24.65],[-7.15,24.65]],48.3,49.8);}
 translate([42,0,20.4]) cylinder(h=5,d=10.3,$fn=180);
 translate([42,0,18.8]) cylinder(h=1.8,d=8.6,$fn=180);
 translate([42,0,24.25]) cylinder(h=.42,d1=10.3,d2=11.14,$fn=180);
 translate([42,-2.25,11.5]) cube([9,4.5,10.9]);
 translate([33,-2.25,11.5]) cube([9,4.5,10.9]);
 // Open the rear bridge from edge into round pocket; no threading needed.
 translate([33,-0.75,22.35])cube([6.5,1.5,3]);
 }
}
module led(){color([0.82,0.83,0.80])translate([42,0,20.4])cylinder(d=10,h=1.2,$fn=100);color([0.95,.91,.73])translate([39.5,-2.5,21.6])cube([5,5,1.5]);}
if(part=="adapter")color([.34,.40,.46])adapter();
if(part=="assembly"){color([.34,.40,.46])adapter();two(){color([.85,.51,.16])carrier();led();}}
if(part=="exploded"){color([.34,.40,.46])adapter();rotate([0,0,180]){color([.85,.51,.16])carrier();led();}translate([18,0,0]){color([.85,.51,.16])carrier();led();}}
if(part=="slider"){color([.85,.51,.16])carrier();}
if(part=="slider_led"){color([.85,.51,.16])carrier();led();}
if(part=="section")color([.34,.40,.46])intersection(){adapter();translate([-55,-50,-1])cube([55,100,45]);}

if(part=="slider_print")translate([-35.8,7.15,24.65])rotate([180,0,0])carrier();
if(part=="collision")intersection(){adapter();two()carrier();}
