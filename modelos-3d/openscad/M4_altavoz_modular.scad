// KIT GeoFab - M4 Altavoz pasivo MODULAR (mm). Licencia CC BY-NC-SA 4.0
// Piezas planas que encajan sin pegamento + bocinas semejantes con una interfaz comun (puerto 40).
// 1) Imprime la probeta y elige la holgura con la que la lengueta entra justa.
// 2) Cambia 'holgura' (y 'e' si usas otro grosor) y exporta cada pieza.
e = 3;            // grosor de las placas
holgura = 0.2;    // holgura de encaje (sale de la probeta)
pared_bocina = 1.6;
pieza = "pared";  // pared | testero | tapa | bocina_k1 | bocina_k2 | adaptador | tapon | rejilla | peine | lengueta
s = e + holgura;  // anchura de ranura
cuello = 8;       // largo del cuello: la interfaz NO se escala

module placa(w, h) { cube([w, h, e]); }

if (pieza == "pared") difference() {            // haz 2
    placa(140, 60);
    for (x = [15, 125]) translate([x - s/2, 30, -1]) cube([s, 31, e + 2]);
}
if (pieza == "testero") difference() {          // haz 2
    union() { placa(80, 60); translate([25, 60, 0]) cube([30, e, e]); }
    for (x = [10, 70]) translate([x - s/2, -1, -1]) cube([s, 31, e + 2]);
    p = 40 + 2 * holgura;
    translate([40 - p/2, 32 - p/2, -1]) cube([p, p, e + 2]);
}
if (pieza == "tapa") difference() {
    placa(140, 72);
    L = 30 + 2 * holgura;
    for (x = [15, 125]) translate([x - s/2, 36 - L/2, -1]) cube([s, L, e + 2]);
    translate([70 - 44, 36 - 8, -1]) cube([88, 16, e + 2]);   // ranura del movil (85 x 13 mm con funda)
}

module tronco(l1, l2, h) {
    hull() {
        translate([-l1/2, -l1/2, 0]) cube([l1, l1, 0.01]);
        translate([-l2/2, -l2/2, h - 0.01]) cube([l2, l2, 0.01]);
    }
}
module bocina(a, b, L) {   // a: entrada (= cuello), b: boca, L: largo del tronco
    off = 2 * pared_bocina / cos(atan(((b - a) / 2) / L));
    difference() {
        union() {
            translate([-a/2, -a/2, 0]) cube([a, a, cuello]);
            translate([0, 0, cuello]) tronco(a + 6, b + off, L);
        }
        translate([0, 0, -0.01]) tronco(a - 2 * pared_bocina, a - 2 * pared_bocina, cuello + 0.02);
        translate([0, 0, cuello]) tronco(a, b, L + 0.01);
    }
}
// bocina k = 2: todas las medidas del tronco son el doble que en k = 1 (el cuello no cambia)
if (pieza == "bocina_k1") bocina(20, 50, 60);
if (pieza == "bocina_k2") bocina(40, 100, 120);
if (pieza == "adaptador") difference() {
    union() { translate([-20, -20, 0]) cube([40, 40, cuello]); translate([-25, -25, cuello]) cube([50, 50, e]); }
    translate([-18, -18, -1]) cube([36, 36, cuello + 1]);
    h = 20 + 2 * holgura;
    translate([-h/2, -h/2, -1]) cube([h, h, cuello + e + 2]);
}
if (pieza == "tapon") union() { translate([-20, -20, 0]) cube([40, 40, cuello]); translate([-25, -25, cuello]) cube([50, 50, e]); }
if (pieza == "rejilla") difference() {
    union() {
        translate([-55, -55, 6]) cube([110, 110, 2]);
        difference() {
            translate([-(100 - 2*holgura)/2, -(100 - 2*holgura)/2, 0]) cube([100 - 2*holgura, 100 - 2*holgura, 6]);
            translate([-(100 - 2*holgura)/2 + 1.6, -(100 - 2*holgura)/2 + 1.6, -1])
                cube([100 - 2*holgura - 3.2, 100 - 2*holgura - 3.2, 8]);
        }
    }
    // estrella de ocho puntas: dos cuadrados girados 45 grados
    R = 44;
    translate([0, 0, 5]) for (a = [0, 45]) rotate([0, 0, a]) translate([-R/sqrt(2), -R/sqrt(2), 0]) cube([R*sqrt(2), R*sqrt(2), 4]);
}
if (pieza == "peine") difference() {   // ranuras de 2,9 a 3,5 mm; la muesca marca la mas estrecha
    cube([104, 30, e]);
    for (i = [0 : 6]) translate([10 + 14 * i - (2.9 + 0.1 * i)/2, 15, -1]) cube([2.9 + 0.1 * i, 16, e + 2]);
    translate([-1, -1, -1]) cube([4, 4, e + 2]);
}
if (pieza == "lengueta") cube([40, 20, e]);
