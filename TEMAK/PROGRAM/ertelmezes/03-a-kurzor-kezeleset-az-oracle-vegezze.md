# „A kurzor kezelését az Oracle végezze”

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

A megnevezett kurzor deklarációjában rögzíted a lekérdezést. A kurzoros FOR minden talált sorhoz ad egy rekordot. Egy számított oszlopot nevezhetsz el úgy, hogy a ciklusban könnyen elérd.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/kurzor.md)

```sql
FOR sor IN <kurzor_neve> LOOP
```

**A kódrészlet olvasása.** A sor a ciklus aktuális rekordja. Ha a lekérdezésben AS mertek az alias, akkor sor.mertek olvasható. A ciklus végéhez END LOOP tartozik. Az első sor kezeléséhez sem kell külön FETCH.

**Próbáld ki.** Üres, egy- és kétsoros lekérdezésnél rendre 0, 1, 2 feldolgozást várj. A fejléc kiírása kívül lehet, ha egyszer kérik.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egyesével dolgozd fel a találatokat.”

1. Először nézd meg a kurzor SELECT-jét két sorral. A felhasznált mezőknek legyen egyértelmű nevük.
2. Kézi FETCH esetén az olvasás után rögtön ellenőrizd a %NOTFOUND értékét. Kurzoros FOR-nál a ciklus végzi az olvasást.
3. Két találatból két feldolgozást várj. Ha az utolsó sor ismétlődik, nézd meg, hol van a kilépés a feldolgozáshoz képest.

**Hasonló művelet korábbi lapon:** [ZH2 / 3. Projektfejléc és kurzoros névsor](../../../GYAKORLAS/ZH/zh2/03-3-projektfejlec-es-kurzoros-nevsor.md).

---

[← „Nincs találat” és „nincs kapcsolt sora”](02-nincs-talalat-es-nincs-kapcsolt-sora.md) · [Következő → „Privát”, „csomagszintű”, „inicializáláskor”](04-privat-csomagszintu-inicializalaskor.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kurzor.md)
