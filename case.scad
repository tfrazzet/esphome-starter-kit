// Stazione meteo ispirata ad Amazon Echo Show - Design elegante

// === PARAMETRI ECHO SHOW STYLE ===
base_width = 148;
base_depth = 86;
base_height = 8;
base_radius = 12;

main_body_width = 145;
main_body_depth = 83;
main_body_height = 50;
body_radius = 8;

screen_bezel_width = 140;
screen_bezel_depth = 78;
screen_height = 25;
screen_angle = 15;

wall_thickness = 2.5;

// === COLORI PER PREVIEW ===
fabric_color = [0.50,0.60, 0.70];
plastic_color = [0.20, 0.30, 0.40];
screen_color = [0.120, 0.180, 0.80];

module weather_station_complete() {
    color(plastic_color) base_platform();
    translate([0, 0, base_height]) 
        color(fabric_color) main_body();
    translate([0, 0, base_height + main_body_height - 8]) 
        color(screen_color) screen_assembly();
}

module base_platform() {
    difference() {
        // Base con profilo Echo Show (molto sottile)
        minkowski() {
            cube([base_width - 2*base_radius, base_depth - 2*base_radius, base_height/2]);
            cylinder(r=base_radius, h=base_height/2, $fn=50);
        }
        
        // Cavità interna
        translate([0, 0, wall_thickness])
            minkowski() {
                cube([base_width - 2*base_radius - 2*wall_thickness, 
                     base_depth - 2*base_radius - 2*wall_thickness, 
                     base_height]);
                cylinder(r=base_radius-wall_thickness, h=base_height/2, $fn=50);
            }
        
        // Griglie ventilazione sul retro (sottili come Echo Show)
        translate([base_width - 2, base_depth/2, base_height/2])
            echo_vent_pattern(30, 8);
        
        // Ingresso cavo (nascosto sul retro)
        translate([base_width, base_depth/2, base_height/2])
            rotate([0, -90, 0])
                cylinder(h=8, d=7, $fn=20);
    }
    
    // Supporti interni componenti
    internal_mounts();
}

module main_body() {
    difference() {
        // Corpo principale con profilo morbido
        hull() {
            // Base del corpo
            translate([0, 0, 0])
                minkowski() {
                    cube([main_body_width - 2*body_radius, main_body_depth - 2*body_radius, 2]);
                    cylinder(r=body_radius, h=2, $fn=50);
                }
            
            // Transizione verso il top inclinato
            translate([0, 15, main_body_height - 10])
                minkowski() {
                    cube([main_body_width - 2*body_radius, main_body_depth - 30 - 2*body_radius, 2]);
                    cylinder(r=body_radius, h=2, $fn=50);
                }
        }
        
        // Cavità interna
        translate([0, 0, -1])
            hull() {
                translate([wall_thickness, wall_thickness, 0])
                    minkowski() {
                        cube([main_body_width - 2*body_radius - 2*wall_thickness, 
                             main_body_depth - 2*body_radius - 2*wall_thickness, 2]);
                        cylinder(r=body_radius-wall_thickness, h=2, $fn=50);
                    }
                
                translate([wall_thickness, 15+wall_thickness, main_body_height - 8])
                    minkowski() {
                        cube([main_body_width - 2*body_radius - 2*wall_thickness, 
                             main_body_depth - 30 - 2*body_radius - 2*wall_thickness, 2]);
                        cylinder(r=body_radius-wall_thickness, h=2, $fn=50);
                    }
            }
        
        // Area tessuto frontale (lato sinistro come Echo Show)
        translate([0, main_body_depth/2 - 25, main_body_height/2 - 15])
            fabric_speaker_area();
        
        // Foro pulsante volume/controllo (lato destro)
        translate([main_body_width - 8, 20, main_body_height - 12])
            rotate([0, 90, 0])
                cylinder(h=10, d=10, $fn=30);
            
        // Microfoni (piccoli fori in alto)
        for(x = [main_body_width/2 - 15, main_body_width/2, main_body_width/2 + 15])
            translate([x, main_body_depth - 20, main_body_height - 5])
                cylinder(h=8, d=2, $fn=10);
    }
}

module screen_assembly() {
    difference() {
        // Bezel dello schermo con transizione morbida
        hull() {
            // Base di attacco al corpo
            translate([0, 15, 0])
                minkowski() {
                    cube([screen_bezel_width - 2*body_radius, screen_bezel_depth - 30 - 2*body_radius, 2]);
                    cylinder(r=body_radius, h=2, $fn=50);
                }
            
            // Top inclinato per lo schermo
            translate([screen_bezel_width/2, screen_bezel_depth - 10, screen_height])
                rotate([screen_angle, 0, 0])
                    cube([screen_bezel_width - 20, screen_bezel_depth - 20, 4], center=true);
        }
        
        // Incasso per display OLED (128x64)
        translate([screen_bezel_width/2, screen_bezel_depth - 15, screen_height - 2])
            rotate([screen_angle, 0, 0]) {
                // Area display
                cube([35, 22, 6], center=true);
                
                // Fori montaggio PCB display
                for(x = [-14, 14])
                    for(y = [-9, 9])
                        translate([x, y, -2])
                            cylinder(h=6, d=2.5, $fn=10);
            }
        
        // Camera frontale (opzionale per futuro)
        translate([screen_bezel_width/2 + 40, screen_bezel_depth - 8, screen_height - 5])
            rotate([screen_angle, 0, 0])
                cylinder(h=6, d=8, $fn=20);
    }
}

module fabric_speaker_area() {
    // Pattern tessuto Echo Show (piccoli fori ravvicinati)
    for(x = [0:1.5:60])
        for(y = [0:1.5:50])
            translate([5, x, y])
                rotate([0, 90, 0])
                    cylinder(h=8, d=0.8, $fn=6);
}

module echo_vent_pattern(width, height) {
    // Pattern ventilazione sottile stile Echo Show
    for(y = [0:1.5:height])
        translate([0, -width/2, y - height/2])
            rotate([0, 90, 0])
                cylinder(h=5, d=0.8, $fn=6);
}

module internal_mounts() {
    // ESP8266 mount (isolato dal resto)
    translate([20, 15, wall_thickness]) {
        difference() {
            cube([25, 18, 8]);
            // Ventilazione sotto
            translate([2, 2, 2])
                cube([21, 14, 4]);
        }
        // Barriera termica
        translate([-3, 0, 0])
            cube([3, 18, 15]);
    }
    
    // Sensori esterni (DHT11, BMP180) - lontani da ESP
    translate([110, 50, wall_thickness]) {
        cube([15, 12, 6]);
        // Condotto aria verso esterno
        translate([7.5, 12, 3])
            rotate([90, 0, 0])
                cylinder(h=15, d=4, $fn=15);
    }
    
    // Supporto display interno
    translate([screen_bezel_width/2 - 20, base_depth - 25, base_height + main_body_height - 15])
        cube([40, 8, 10]);
}

// Incastri per assemblaggio (da aggiungere se necessario)
module assembly_clips() {
    // Clip nascosti per assemblaggio elegante
    clip_positions = [[25, 10], [125, 10], [75, 75]];
    for(pos = clip_positions) {
        translate([pos[0], pos[1], base_height])
            cylinder(h=3, d1=3, d2=4, $fn=15);
    }
}

// === RENDERING PRINCIPALE ===
weather_station_complete();

// Per stampa separata (decommenta):
// base_platform();
// translate([160, 0, 0]) main_body();
// translate([320, 0, 0]) screen_assembly();