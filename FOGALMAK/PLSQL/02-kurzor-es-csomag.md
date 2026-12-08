# Kurzor és csomag

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

A kurzor eredménysorokat ad egymás után. A `CURSOR c(p_id NUMBER) IS SELECT ...` explicit deklaráció után a `FOR r IN c(v_id) LOOP` megnyit, olvas és lezár automatikusan. A `FOR r IN (SELECT ...) LOOP` ugyanezt teszi névtelen lekérdezéssel. Kézi lépések `OPEN`, `FETCH ... INTO`, `EXIT WHEN c%NOTFOUND`, feldolgozás, `CLOSE`. Üres eredményre a kurzoros FOR nulla iterációt végez. Számold ki vagy fűzd össze az adatot a kimeneti elvárás szerint, és adj aliasokat a számított mezőknek.

**Csomag sorrendje.** Előbb `CREATE OR REPLACE PACKAGE` fejléc, utána `PACKAGE BODY` törzs. A fejlécben szereplő programelemek a hívók számára elérhetők. A törzsben deklarált változó privát. A törzs utolsó, opcionális `BEGIN` blokkja a csomag első használatakor munkamenetenként inicializál. A fejléc és törzs aláírása egyezzen.

A nyilvános fejléc kezdete `CREATE OR REPLACE PACKAGE <név> AS`. A törzs kezdete `CREATE OR REPLACE PACKAGE BODY <név> AS`. A privát állapot deklarációja a törzsben, az induló értékadás a törzs záró inicializáló részében legyen.

Gyakorláskor külön fordítsd a két egységet. Ellenőrizd a `USER_ERRORS` nézetet. Kívülről a hívás `<csomag>.<fnev>(...)`. Adatmódosító eljárást teszthez névtelen blokkban hívj, és a tranzakciót tudatosan zárd.
