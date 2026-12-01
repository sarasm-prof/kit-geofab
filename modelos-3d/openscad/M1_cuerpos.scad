// KIT GeoFab - M1 Cuerpos geometricos (mm). Licencia CC BY-NC-SA 4.0
// Cambia los parametros y elige la pieza con 'pieza'.
lado = 60;      // lado de la base de cubo, prismas y piramide
altura = 90;    // altura de prismas y piramide
radio = 30;     // radio de cilindro, cono y esfera
altura_r = 60;  // altura de cilindro y cono
pieza = "cubo"; // cubo | prisma4 | prisma3 | prisma6 | piramide | cilindro | cono | esfera
$fn = 96;

if (pieza == "cubo") translate([-lado/2, -lado/2, 0]) cube([lado, lado, lado]);
if (pieza == "prisma4") translate([-lado/2, -lado/2, 0]) cube([lado, lado, altura]);
if (pieza == "prisma3") rotate([0, 0, 90]) cylinder(h = altura, r = lado / sqrt(3), $fn = 3);
if (pieza == "prisma6") cylinder(h = altura, r = lado / 2, $fn = 6);   // lado del hexagono = lado/2
if (pieza == "piramide") rotate([0, 0, 45]) cylinder(h = altura, r1 = lado / sqrt(2), r2 = 0, $fn = 4);
if (pieza == "cilindro") cylinder(h = altura_r, r = radio);
if (pieza == "cono") cylinder(h = altura_r, r1 = radio, r2 = 0);
if (pieza == "esfera") translate([0, 0, radio]) sphere(r = radio);
