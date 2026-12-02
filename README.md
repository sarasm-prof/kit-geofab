# KIT GeoFab

Materiales abiertos para trabajar geometría espacial, medida, proporcionalidad y semejanza en 3.º de ESO (Andalucía) **sin depender de una impresora 3D**. Cada pieza existe en tres modos equivalentes: cartulina, GeoGebra 3D y, de forma opcional, impresión 3D.

Forma parte del Trabajo Fin de Máster *Programación didáctica anual de Matemáticas de 3.º de ESO en Andalucía: geometría, medida y proporcionalidad con el KIT GeoFab* (Máster de Profesorado, VIU, 2026-2027).

**Versión 1.1** · diciembre de 2026.

## Módulos

| Módulo | Contenido | Situación de aprendizaje |
| --- | --- | --- |
| M1 | Cuerpos geométricos: cubo, prismas, pirámide, cilindro, cono y esfera | SA9 GeoFab 3D |
| M2 | Recipientes de volumen equivalente (factor 1/3 y relación de Arquímedes) | SA9 GeoFab 3D |
| M3 | Familia de cuerpos semejantes con razón k = 1, 2 y 3 | SA10 y SA3 |
| M4 | Altavoz pasivo **modular**: cámara-soporte de piezas planas que encajan sin pegamento, interfaz estándar «puerto 40», bocinas semejantes k = 1 y k = 2, adaptador, tapón, rejilla con estrella de ocho puntas y probeta de tolerancias | SA10 Del plano al prototipo |
| M5 | Teselas nazaríes y cuadrícula de coordenadas | SA11 Mosaicos de al-Ándalus |

## Contenido del repositorio

```
fichas-alumnado/        fichas F1–F10: versión estándar y de lectura fácil (con iconos de elaboración propia), en PDF y en Word (.docx)
tarjetas-ampliacion/    tarjetas A1–A8 del programa de profundización, en PDF y en Word
guia-docente/           guía docente con solucionario y glosario (español, inglés, lectura fácil y seguimiento de LSE), en PDF y en Word
videos/                 vídeos V1–V4 sin audio, con subtítulos (.srt e incrustados), hueco para la ventana LSE y guiones
plantillas-cartulina/   PDF a tamaño real (A4/A3). Imprimir al 100 %: cada página trae una barra de 10 cm para comprobarlo
modelos-3d/stl/         27 piezas listas para laminar (milímetros)
modelos-3d/openscad/    fuentes paramétricas para modificar medidas
```

## Applets de GeoGebra

Cuatro applets de elaboración propia acompañan a las fichas. Se abren en el navegador, sin instalar nada y sin crear cuenta. En clase se usan en los ordenadores del centro o proyectados en la pizarra digital.

| Applet | Ficha | Para qué sirve | Enlace |
| --- | --- | --- | --- |
| Desarrollos GeoFab | F2 · ¿Cuánta cartulina necesito? | Ver cómo se despliega cada cuerpo y comprobar el área exacta | https://www.geogebra.org/m/wnzxh8e3 |
| Prisma y pirámide | F3 · El misterio del 1/3 | Cambiar la base y la altura con deslizadores y comprobar que V(pirámide) = V(prisma)/3 | https://www.geogebra.org/m/wad7ak5v |
| Razón de semejanza | F5 · Familias semejantes | Variar k y ver cómo cambian la longitud (k), el área (k²) y el volumen (k³) | https://www.geogebra.org/m/ny6rdxmc |
| Movimientos | F9 · Teselas nazaríes | Aplicar traslaciones, giros y simetrías a una tesela y comprobar que cubre el plano | https://www.geogebra.org/m/eubscmqh |

Pendiente de añadir: la grabación de la ventana LSE de los vídeos y del glosario signado, que se hará con el intérprete del centro. Las rúbricas están en el TFM.

## Medidas de referencia

Todas las piezas parten de una base de 6 cm y una altura de 9 cm, o de un radio de 3 cm, para comparar volúmenes a simple vista. Los recipientes de M2 tienen esas medidas **por dentro**, así que su capacidad coincide con el volumen teórico.

| Pieza | Volumen o capacidad |
| --- | --- |
| Prisma 6 × 6 × 9 cm | 324 cm³ |
| Pirámide 6 × 6 cm, altura 9 cm | 108 cm³ (1/3 del prisma) |
| Cilindro r = 3 cm, h = 6 cm | 54π ≈ 169,6 cm³ |
| Cono r = 3 cm, h = 6 cm | 18π ≈ 56,5 cm³ (1/3 del cilindro) |
| Semiesfera r = 3 cm | 18π ≈ 56,5 cm³ (1/3 del cilindro) |

## M4: altavoz pasivo modular

![Altavoz modular montado](modelos-3d/M4_montaje.png)

El móvil se pone de pie dentro de una cámara de cinco placas (2 paredes, 2 testeros y 1 tapa) que encajan por ranuras y espigas. El sonido sale por los dos puertos de los testeros, donde se conectan módulos intercambiables. El objetivo es trabajar como un equipo de ingeniería de diseño: requisitos, interfaz, tolerancias, escalado y prueba A/B.

| Pieza | Medidas (mm) | Para qué sirve |
| --- | --- | --- |
| Pared (×2) | 140 × 60, ranuras desde arriba | Laterales de la cámara |
| Testero (×2) | 80 × 60 + espiga, puerto de 40 + holgura | Extremos de la cámara; cada uno tiene un puerto |
| Tapa | 140 × 72, ranura del móvil de 88 × 16 | Sujeta el móvil de pie (hasta 85 × 13 mm con funda) |
| Bocina k = 1 | entrada 20, boca 50, largo 60 | Tronco de pirámide; se conecta con el adaptador |
| Bocina k = 2 | entrada 40, boca 100, largo 120 | Doble de la k = 1: cartulina × 4, aire × 8 (78 → 624 cm³) |
| Cuello (interfaz) | 40 (o 20) × 8 | Igual en todas las bocinas: la interfaz no se escala |
| Adaptador 40 → 20 y tapón 40 | 50 × 50 | Conectar la bocina pequeña; cerrar un puerto en la prueba A/B |
| Rejilla (opcional) | 110 × 110, estrella de ocho puntas | Encaja en la boca k = 2; enlace con los mosaicos de la SA11 |
| Probeta | peine con ranuras de anchura creciente | Elegir la holgura antes de fabricar |

- En cartón: las placas se recortan en cartón de unos 3 mm (ranuras dibujadas de 3,5 mm, que se ajustan con la probeta) y las bocinas en cartulina.
- En PLA: placas de 3 mm con ranuras de 3,2 mm (holgura de 0,2 mm). Si la probeta impresa da otro valor, se cambia `holgura` en `M4_altavoz_modular.scad`.
- Masa orientativa en PLA (1,24 g/cm³, pared maciza): bocina k = 1 ≈ 26 g y k = 2 ≈ 99 g. Con la pared del mismo grosor, el plástico crece casi como k² y no como k³.

## Impresión 3D (opcional)

- Parámetros orientativos: PLA, capa de 0,2 mm, relleno del 15–20 %. Ajustar a la impresora disponible.
- Recipientes de pirámide y cono: imprimir **boca abajo** (con el borde sobre la cama) para no necesitar soportes. En clase se apoyan dentro de un vaso o del recipiente prisma.
- La esfera y la semiesfera necesitan soportes o se sustituyen por bolas de porexpán de 6 cm.
- Los STL publicados se han comprobado: mallas cerradas y volúmenes iguales a los teóricos (error menor del 0,2 % en las piezas redondas). La plantilla de cartón y las piezas impresas de M4 comparten las mismas medidas. Para cambiar una medida, se edita el archivo OpenSCAD correspondiente y se exporta de nuevo a STL.

## Software

Todo es gratuito y el alumnado no necesita crear cuentas: GeoGebra (uso educativo no comercial), LibreOffice Calc, OpenSCAD, Ultimaker Cura o Creality Print.

## Mejoras y sugerencias

Si quieres proponer una corrección o una mejora, abre una incidencia en la pestaña *Issues* de este repositorio.

## Licencia

© 2026 Sara Sánchez Martín. Materiales publicados con licencia [Creative Commons Atribución-NoComercial-CompartirIgual 4.0 Internacional (CC BY-NC-SA 4.0)](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.es). Puedes copiarlos y adaptarlos citando la autoría, sin uso comercial y compartiendo las adaptaciones con la misma licencia.

Para citar el KIT, usa los datos de `CITATION.cff` o el DOI de Zenodo: https://doi.org/10.5281/zenodo.24731856

