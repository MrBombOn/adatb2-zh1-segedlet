# Kurzor és csomag

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/PLSQL/README.md)

A kurzor eredménysorokat ad egymás után. A `CURSOR c(p_id NUMBER) IS SELECT ...` explicit deklaráció után a `FOR r IN c(v_id) LOOP` megnyit, olvas és lezár automatikusan. A `FOR r IN (SELECT ...) LOOP` ugyanezt teszi névtelen lekérdezéssel. Kézi lépések `OPEN`, `FETCH ... INTO`, `EXIT WHEN c%NOTFOUND`, feldolgozás, `CLOSE`. Üres eredményre a kurzoros FOR nulla iterációt végez. Számold ki vagy fűzd össze az adatot a kimeneti elvárás szerint, és adj aliasokat a számított mezőknek.

**Csomag sorrendje.** Előbb `CREATE OR REPLACE PACKAGE` fejléc, utána `PACKAGE BODY` törzs. A fejlécben szereplő programelemek a hívók számára elérhetők. A törzsben deklarált változó privát. A törzs utolsó, opcionális `BEGIN` blokkja a csomag első használatakor munkamenetenként inicializál. A fejléc és törzs aláírása egyezzen.

A nyilvános fejléc kezdete `CREATE OR REPLACE PACKAGE <név> AS`. A törzs kezdete `CREATE OR REPLACE PACKAGE BODY <név> AS`. A privát állapot deklarációja a törzsben, az induló értékadás a törzs záró inicializáló részében legyen.

Gyakorláskor külön fordítsd a két egységet. Ellenőrizd a `USER_ERRORS` nézetet. Kívülről a hívás `<csomag>.<fnev>(...)`. Adatmódosító eljárást teszthez névtelen blokkban hívj, és a tranzakciót tudatosan zárd.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egyesével dolgozd fel a találatokat.”

1. Először nézd meg a kurzor SELECT-jét két sorral. A felhasznált mezőknek legyen egyértelmű nevük.
2. Kézi FETCH esetén az olvasás után rögtön ellenőrizd a %NOTFOUND értékét. Kurzoros FOR-nál a ciklus végzi az olvasást.
3. Két találatból két feldolgozást várj. Ha az utolsó sor ismétlődik, nézd meg, hol van a kilépés a feldolgozáshoz képest.

**Hasonló művelet korábbi lapon:** [ZH2 / 3. Projektfejléc és kurzoros névsor](../../../GYAKORLAS/ZH/zh2/03-3-projektfejlec-es-kurzoros-nevsor.md).

---

[← Függvény eljárás kivétel](01-fuggveny-eljaras-kivetel.md) · [Következő → Objektumok és kollekciók](../../TIPUS/fogalmak/03-objektumok-es-kollekciok.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kurzor.md)
