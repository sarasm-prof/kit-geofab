// KIT GeoFab - M3 Familia de cuerpos semejantes (mm). Licencia CC BY-NC-SA 4.0
// k = razon de semejanza. Con k = 1: cubo de 20 mm y piramide de base 20 mm y altura 30 mm.
k = 1;
pieza = "cubo"; // cubo | piramide
a = 20 * k;
if (pieza == "cubo") translate([-a/2, -a/2, 0]) cube([a, a, a]);
if (pieza == "piramide") rotate([0, 0, 45]) cylinder(h = 30 * k, r1 = a / sqrt(2), r2 = 0, $fn = 4);
