# 3. Projektfejléc és kurzoros névsor

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A projekt nevét egyetlen soros beolvasással kérd. A megnevezett kurzort ezután FOR ciklussal járd be, így az Oracle végzi a megnyitást és zárást. A hiányzó fejléc ágán fejezd be a feldolgozást.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/PROGRAM/peldak/kurzor.md)

```sql
CURSOR <kurzor> IS <lekerdezes>;
FOR r IN <kurzor> LOOP
```

Első sor a deklarációba, második a végrehajtható részbe kerül. Az r egy eredménysor, a mezőt r.<oszlop> formában éred el. A ciklust END LOOP zárja. Implicit kurzoros FOR esetében a név helyén a zárójelezett lekérdezés áll.

**Önellenőrzés.** Próbáld létező, de résztvevő nélküli projekttel és hiányzó projekttel. Különböző konzolkimenetet vársz.

[Részletesen: Kurzoros bejárás](../../../TEMAK/PROGRAM/README.md#lepes-3) · [Értelmezési példa: „A kurzor kezelését az Oracle végezze”](../../../TEMAK/PROGRAM/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egyesével dolgozd fel a találatokat.”

1. Először nézd meg a kurzor SELECT-jét két sorral. A felhasznált mezőknek legyen egyértelmű nevük.
2. Kézi FETCH esetén az olvasás után rögtön ellenőrizd a %NOTFOUND értékét. Kurzoros FOR-nál a ciklus végzi az olvasást.
3. Két találatból két feldolgozást várj. Ha az utolsó sor ismétlődik, nézd meg, hol van a kilépés a feldolgozáshoz képest.

---

[← 2. Dolgozóhoz tartozó objektumlista](02-2-dolgozohoz-tartozo-objektumlista.md) · [Következő → 4. Óradíjkezelő csomag](04-4-oradijkezelo-csomag.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/PROGRAM/peldak/kurzor.md)
