# 1. Hogyan függ össze a kezdőérték, a trigger és a betöltés?

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Mit kell észrevenni?** A betöltő elhagyja az új sor azonosítóját, egy későbbi sor azonban már számít erre az értékre. Ha az első generált kulcs elcsúszik, a hiba akár csak egy későbbi idegen kulcs beszúrásánál válik láthatóvá.

1. Olvasd végig az init és a betöltő két külön szerepét. Minden célhoz írd fel a tábla nevét, PK oszlopát, előírt induló értékét és azt, hogy melyik későbbi tábla hivatkozik rá.
2. Futtasd az előkészítést a feladathoz kijelölt gyakorlókörnyezetben. Ellenőrizd a sémát és a szükséges rendszerjogokat. A kiadott ZH3 init GRANT listájában szerepel a CREATE SEQUENCE, viszont a CREATE TRIGGER és CREATE JOB külön ellenőrzést igényel.
3. Döntsd el, honnan kap új értéket az egyes sorok kulcsa. A trigger időpontja meghatározza, hogy az új sor beszúrása előtt tölthető-e a mező. A FOR EACH ROW biztosítja a soronkénti működést.
4. Fordítás után vizsgáld a USER_ERRORS és USER_OBJECTS nézeteket. Csak ezután jöjjön a betöltés. A szekvencia értékét a ténylegesen beszúrt sorból olvasd vissza.

**Kis próba.** Ha két független számozás 30-tól és 80-tól indul, a két táblába felváltva beszúrva külön sorozatot vársz: 30, 31 és 80, 81. Ha közös számlálót használsz, már az első körben eltér az eredmény. A szekvencia nem ígér hézagmentességet.

**Hibakeresés.** NULL kulcs → futott-e a megfelelő eseményű sortrigger? Érvénytelen trigger → első fordítási hiba. Hiányzó szülő → az első tényleges kulcsok és a betöltés sorrendje. [Trigger szintaxisa](../../../TEMAK/HALADO/README.md#lepes-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az azonosító beszúráskor keletkezzen.”

1. Táblánként ellenőrizd, melyik kulcsot és melyik szekvenciát párosítod. A kezdőértéket még betöltés előtt állítsd be.
2. A sortrigger fordítását az első INSERT előtt ellenőrizd. A NEXTVAL próbából történő meghívása is elfogyaszt egy értéket.
3. Az első ténylegesen beszúrt sort kérdezd le. Utána nézd meg, hogy a kapcsolt tesztsor ugyanarra a kulcsra mutat-e.

**Hasonló művelet korábbi lapon:** [PROBA3 / 1. Automatikus kulcsok a betöltés előtt](../proba3/01-1-automatikus-kulcsok-a-betoltes-elott.md).

---

[← ZH3-próba · öt összetett feladat levezetése](README.md) · [Következő → 2. Hogyan lesz a feladatmondatból hibacsomag?](02-2-hogyan-lesz-a-feladatmondatbol-hibacsomag.md) · [Következő → 2. Hogyan lesz a feladatmondatból hibacsomag?](02-2-hogyan-lesz-a-feladatmondatbol-hibacsomag.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/trigger.md)
