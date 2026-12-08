# 3. Kurzoros bejárás

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
CURSOR <kurzor> IS <lekerdezes>;
FOR r IN <kurzor> LOOP
```

Első sor a deklarációba, második a végrehajtható részbe kerül. Az r egy eredménysor, a mezőt r.<oszlop> formában éred el. A ciklust END LOOP zárja. Implicit kurzoros FOR esetében a név helyén a zárójelezett lekérdezés áll.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egyesével dolgozd fel a találatokat.”

1. Először nézd meg a kurzor SELECT-jét két sorral. A felhasznált mezőknek legyen egyértelmű nevük.
2. Kézi FETCH esetén az olvasás után rögtön ellenőrizd a %NOTFOUND értékét. Kurzoros FOR-nál a ciklus végzi az olvasást.
3. Két találatból két feldolgozást várj. Ha az utolsó sor ismétlődik, nézd meg, hol van a kilépés a feldolgozáshoz képest.

**Hasonló művelet korábbi lapon:** [ZH2 / 3. Projektfejléc és kurzoros névsor](../../ZH/zh2/03-3-projektfejlec-es-kurzoros-nevsor.md).
