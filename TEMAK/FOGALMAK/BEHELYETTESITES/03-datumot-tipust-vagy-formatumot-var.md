# Dátumot, típust vagy formátumot vár?

[Vissza a START döntési pontjához](../../../START/README.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

| Feladat | Elfogadható alak | Mit vizsgálj? |
|---|---|---|
| Rögzített nap | `DATE '2026-03-05'` | Év-hónap-nap, éjféli időpont. |
| Szöveg olvasása ismert formátumból | `TO_DATE('05.03.2026','DD.MM.YYYY')` | A második érték írja le az elsőt. |
| Mai nap idő nélkül | `TRUNC(SYSDATE)` | A DATE tárol időt is. Másnap éjfélig a felső határ legyen kizáró. |
| Eltolás napokkal vagy hónapokkal | `nap + 7`, `ADD_MONTHS(nap, -2)` | A második példában a negatív egész hónapokkal lép vissza. |
| Változó hosszú szöveg | `VARCHAR2(80 CHAR)` | A 80 karakterkapacitás. A CHAR kulcsszó itt hosszegység. |
| Szám pontossággal | `NUMBER(5,2)` | Összesen öt számjegy, ebből kettő tizedes. 999.99 elfér, 1000.00 nem. |
| Táblatérkvóta | `QUOTA 20M ON users` | A 20M méret, a users létező táblatér neve. A helyi beállítást ellenőrizd. |

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy adott nap előtt vagy után.”

1. Írd fel az időegységet. Egy nap kezdete, egy pontos időpillanat és egy naptári hónap eltérő határ.
2. Rajzolj három pontot: közvetlenül a határ előtt, pontosan rajta, közvetlenül utána. Rendelj mindegyikhez célágat.
3. Ha minden bemenő sornak egy célba kell kerülnie, vesd össze a forrás darabszámát a célágak együttes növekményével.

**Hasonló művelet korábbi lapon:** [ZH1 / 6. Dátum szerinti szétválogatás](../../../GYAKORLAS/ZH/zh1/06-6-datum-szerinti-szetvalogatas.md) · [ZH1-POTPOT / 3. Adatok relatív dátumokkal](../../../GYAKORLAS/ZH/zh1-potpot/04-3-adatok-relativ-datumokkal.md).

---

[← Oszloplista, kifejezés, feltétel vagy rendezés?](02-oszloplista-kifejezes-feltetel-vagy-rendezes.md) · [Következő → PL/SQL-ben hová írhatok értéket?](04-pl-sql-ben-hova-irhatok-erteket.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
