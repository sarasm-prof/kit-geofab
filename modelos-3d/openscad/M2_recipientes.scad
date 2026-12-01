// KIT GeoFab - M2 Recipientes de volumen equivalente (mm). Licencia CC BY-NC-SA 4.0
// Las medidas son INTERIORES: la capacidad coincide con el volumen teorico.
lado = 60; altura = 90;      // prisma y piramide
radio = 30; altura_r = 60;   // cilindro y cono; semiesfera de radio 'radio'
t = 1.2;                     // grosor de pared
pieza = "prisma";            // prisma | piramide | cilindro | cono | semiesfera
$fn = 96;

module piramide_invertida(l, h, z0) {
    // punta hacia abajo en z0, base (boca) de lado l a la altura z0 + h
    translate([0, 0, z0 + h]) mirror([0, 0, 1]) rotate([0, 0, 45]) cylinder(h = h, r1 = l / sqrt(2), r2 = 0, $fn = 4);
}
module cono_invertido(r, h, z0) {
    translate([0, 0, z0 + h]) mirror([0, 0, 1]) cylinder(h = h, r1 = r, r2 = 0);
}

if (pieza == "prisma") difference() {
    translate([-(lado/2 + t), -(lado/2 + t), 0]) cube([lado + 2*t, lado + 2*t, altura + t]);
    translate([-lado/2, -lado/2, t]) cube([lado, lado, altura + 1]);
}
if (pieza == "piramide") {
    d = t / sin(atan((lado/2) / altura));
    difference() {
        piramide_invertida(2 * (altura + d) * (lado/2) / altura, altura + d, 0);
        piramide_invertida(lado, altura + 0.01, d);
    }
}
if (pieza == "cilindro") difference() {
    cylinder(h = altura_r + t, r = radio + t);
    translate([0, 0, t]) cylinder(h = altura_r + 1, r = radio);
}
if (pieza == "cono") {
    d = t / sin(atan(radio / altura_r));
    difference() {
        cono_invertido((altura_r + d) * radio / altura_r, altura_r + d, 0);
        cono_invertido(radio, altura_r + 0.01, d);
    }
}
if (pieza == "semiesfera") translate([0, 0, radio + t]) difference() {
    sphere(r = radio + t);
    sphere(r = radio);
    translate([-(radio + 2*t), -(radio + 2*t), 0]) cube([2*(radio + 2*t), 2*(radio + 2*t), radio + 2*t]);
}
