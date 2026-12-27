// ============================================================================
// POLARIS PRISM MINI-TOWER - Version Finale (100% alignée et solide)
// ============================================================================

tour_largeur     = 160;
tour_profondeur  = 220;
tour_hauteur     = 280;
epaisseur_paroi  = 3.2;
hauteur_socle    = 48;
hauteur_pieds    = 14;
epaisseur_plexi  = 3.2;

pcb_L = 91.5;
pcb_P = 110.0;
pcb_marge = 4.0;

// Choisis "tout", "socle", "colonne_avant", "chassis_arriere", "toit" ou "diffuseurs_led"
piece_a_afficher = "tout"; 

$fn = 36;

if (piece_a_afficher == "tout") {
    translate([0, 0, hauteur_pieds]) {
        color("#22252a") socle_bas();
        translate([0, 0, hauteur_socle]) {
            color("#2b2f36") colonne_avant();
            color("#262a30") chassis_arriere();
            %vitres_panoramiques();
        }
        color("#00f0ff", 0.92) diffuseurs_led();
        translate([0, 0, tour_hauteur - 22])
            color("#22252a") toit_superieur();
    }
    color("#181a1e") quatre_pieds();
}
else if (piece_a_afficher == "socle") socle_bas();
else if (piece_a_afficher == "colonne_avant") colonne_avant();
else if (piece_a_afficher == "chassis_arriere") chassis_arriere();
else if (piece_a_afficher == "toit") toit_superieur();
else if (piece_a_afficher == "diffuseurs_led") diffuseurs_led();

// --- PIÈCE 1 : SOCLE INFÉRIEUR & SUPPORT PCB (91.5 x 110 mm) ---
module socle_bas() {
    difference() {
        cube([tour_largeur, tour_profondeur, hauteur_socle]);
        
        translate([epaisseur_paroi, epaisseur_paroi, epaisseur_paroi])
            cube([tour_largeur - 2*epaisseur_paroi, tour_profondeur - 2*epaisseur_paroi, hauteur_socle]);
        
        // Ouverture USB-C à droite
        translate([tour_largeur - epaisseur_paroi - 1, 35, 12])
            cube([epaisseur_paroi + 2, 16, 10]);
            
        // Trou molette (SW3)
        translate([74, -1, 26])
            rotate([-90, 0, 0]) cylinder(d = 8.5, h = epaisseur_paroi + 2);
            
        // 4 trous switches mécaniques (SW4 à SW7)
        translate([89 - 7, -1, 19]) cube([14.2, epaisseur_paroi + 2, 14.2]);
        translate([108.05 - 7, -1, 19]) cube([14.2, epaisseur_paroi + 2, 14.2]);
        translate([127.10 - 7, -1, 19]) cube([14.2, epaisseur_paroi + 2, 14.2]);
        translate([146.15 - 7, -1, 19]) cube([14.2, epaisseur_paroi + 2, 14.2]);
        
        // Rainure LED sous-bassement avant
        translate([10, -0.5, 4])
            cube([tour_largeur - 20, 2.5, 8]);
    }
    
    // 4 Entretoises M3 pour visser ton PCB (91.5 x 110 mm)
    px = tour_largeur - pcb_L - 8;
    py = 10;
    translate([px + pcb_marge, py + pcb_marge, epaisseur_paroi]) entretoise_m3(10);
    translate([px + pcb_L - pcb_marge, py + pcb_marge, epaisseur_paroi]) entretoise_m3(10);
    translate([px + pcb_marge, py + pcb_P - pcb_marge, epaisseur_paroi]) entretoise_m3(10);
    translate([px + pcb_L - pcb_marge, py + pcb_P - pcb_marge, epaisseur_paroi]) entretoise_m3(10);
}

// --- PIÈCE 2 : COLONNE TECHNIQUE AVANT (Écran 3.5" ouvert + Néon) ---
module colonne_avant() {
    H_col = tour_hauteur - hauteur_socle - 22;
    L_col = 84;
    P_col = 42;
    
    translate([tour_largeur - L_col, 0, 0]) {
        difference() {
            cube([L_col, P_col, H_col]);
            
            // Évidement intérieur
            translate([epaisseur_paroi, epaisseur_paroi, -1])
                cube([L_col - 2*epaisseur_paroi, P_col - epaisseur_paroi + 1, H_col + 2]);
            
            // Fenêtre traversante pour écran tactile 3.5" (50 x 74 mm)
            translate([24, -2, H_col - 92])
                cube([50, epaisseur_paroi + 4, 74]);
                
            // Rainure verticale pour ruban LED WS2812B
            translate([7, -0.5, 10])
                cube([11, 2.2, H_col - 20]);
                
            // Glissière vitre avant gauche
            translate([-0.5, 10, -1])
                cube([3, epaisseur_plexi, H_col + 2]);
        }
    }
}

// --- PIÈCE 3 : CHÂSSIS ARRIÈRE & RASPBERRY PI 5 ---
module chassis_arriere() {
    H_arr = tour_hauteur - hauteur_socle - 22;
    P_arr = 55;
    
    translate([0, tour_profondeur - P_arr, 0]) {
        difference() {
            cube([tour_largeur, P_arr, H_arr]);
            
            translate([epaisseur_paroi, -1, -1])
                cube([tour_largeur - 2*epaisseur_paroi, P_arr - epaisseur_paroi + 1, H_arr + 2]);
            
            // Découpe arrière située juste à droite des 4 vis pour les prises du Raspberry Pi 5
            translate([108, P_arr - epaisseur_paroi - 1, 35])
                cube([28, epaisseur_paroi + 2, 92]);
                
            // Grille d'aération arrière haute
            translate([25, P_arr - epaisseur_paroi - 1, H_arr - 60]) cube([tour_largeur - 50, epaisseur_paroi + 2, 4]);
            translate([25, P_arr - epaisseur_paroi - 1, H_arr - 50]) cube([tour_largeur - 50, epaisseur_paroi + 2, 4]);
            translate([25, P_arr - epaisseur_paroi - 1, H_arr - 40]) cube([tour_largeur - 50, epaisseur_paroi + 2, 4]);
            translate([25, P_arr - epaisseur_paroi - 1, H_arr - 30]) cube([tour_largeur - 50, epaisseur_paroi + 2, 4]);
            translate([25, P_arr - epaisseur_paroi - 1, H_arr - 20]) cube([tour_largeur - 50, epaisseur_paroi + 2, 4]);
            
            // Glissière vitre latérale gauche
            translate([4, -0.5, -1])
                cube([epaisseur_plexi, 12, H_arr + 2]);
        }
        
        // 4 Entretoises M3 Raspberry Pi 5 (58 x 49 mm) sur paroi pleine et solide
        translate([42, P_arr - epaisseur_paroi, 45]) rotate([90, 0, 0]) entretoise_m3(8);
        translate([100, P_arr - epaisseur_paroi, 45]) rotate([90, 0, 0]) entretoise_m3(8);
        translate([42, P_arr - epaisseur_paroi, 94]) rotate([90, 0, 0]) entretoise_m3(8);
        translate([100, P_arr - epaisseur_paroi, 94]) rotate([90, 0, 0]) entretoise_m3(8);
    }
}

// --- PIÈCE 4 : CAPOT SUPÉRIEUR ---
module toit_superieur() {
    difference() {
        cube([tour_largeur, tour_profondeur, 22]);
        translate([25, 50, -1]) cube([tour_largeur - 50, 6, 24]);
        translate([25, 65, -1]) cube([tour_largeur - 50, 6, 24]);
        translate([25, 80, -1]) cube([tour_largeur - 50, 6, 24]);
        translate([25, 95, -1]) cube([tour_largeur - 50, 6, 24]);
        translate([25, 110, -1]) cube([tour_largeur - 50, 6, 24]);
        translate([25, 125, -1]) cube([tour_largeur - 50, 6, 24]);
        translate([25, 140, -1]) cube([tour_largeur - 50, 6, 24]);
        
        // Rainure LED supérieure avant
        translate([10, -0.5, 7])
            cube([tour_largeur - 20, 2.5, 8]);
        
        // Rainures vitres
        translate([4, 10, -1]) cube([epaisseur_plexi, tour_profondeur - 65, 5]);
        translate([4, 10, -1]) cube([75, epaisseur_plexi, 5]);
    }
}

// --- PIÈCE 5 : LES 3 DIFFUSEURS NÉON LED (Filament blanc translucide) ---
module diffuseurs_led() {
    H_col = tour_hauteur - hauteur_socle - 22;
    // 1. Barre néon verticale principale
    translate([tour_largeur - 84 + 7.2, -1.2, hauteur_socle + 10.2])
        cube([10.6, 2.0, H_col - 20.4]);
    // 2. Barre néon horizontale inférieure (socle)
    translate([10.2, -1.2, 4.2])
        cube([tour_largeur - 20.4, 2.0, 7.6]);
    // 3. Barre néon horizontale supérieure (toit)
    translate([10.2, -1.2, tour_hauteur - 22 + 7.2])
        cube([tour_largeur - 20.4, 2.0, 7.6]);
}

module quatre_pieds() {
    translate([12, 15, 0]) cube([20, 20, hauteur_pieds]);
    translate([tour_largeur - 32, 15, 0]) cube([20, 20, hauteur_pieds]);
    translate([12, tour_profondeur - 35, 0]) cube([20, 20, hauteur_pieds]);
    translate([tour_largeur - 32, tour_profondeur - 35, 0]) cube([20, 20, hauteur_pieds]);
}

module vitres_panoramiques() {
    H_vitre = tour_hauteur - hauteur_socle - 22;
    translate([4, 10, 0]) cube([3, tour_profondeur - 65, H_vitre]);
    translate([4, 10, 0]) cube([74, 3, H_vitre]);
}

module entretoise_m3(h = 8) {
    difference() {
        cylinder(d = 6.5, h = h);
        translate([0, 0, -0.5]) cylinder(d = 2.9, h = h + 1);
    }
}
