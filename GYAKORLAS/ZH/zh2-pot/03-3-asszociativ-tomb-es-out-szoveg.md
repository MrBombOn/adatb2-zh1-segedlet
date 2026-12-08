# 3. Asszociatív tömb és OUT szöveg

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A számként tárolt kulcsot alakítsd szöveggé. Az érték a kiírandó rövid szöveg. Feltöltés után a valóban létező kulcsokon lépkedj, majd add át az összefűzött értéket az OUT paraméternek.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/PROGRAM/peldak/kurzor.md)

```sql
TYPE <nev> IS TABLE OF VARCHAR2(100) INDEX BY VARCHAR2(40);
```

A bal oldali típus a tárolt értéké, a jobb oldali a kulcsé. A tömböt tömb(kulcs) := érték alakban töltheted. FIRST adja az első kulcsot, NEXT(aktuális_kulcs) a következőt. A szöveges kulcsok közt ne számlálj egyesével.

**Önellenőrzés.** Próbálj hézagos kulcsokat. Három elem között kettő elválasztó legyen. A hívó változóját az eljárásból visszatérve vizsgáld.

[Részletesen: Kulcs szerinti tömb](../../../TEMAK/TIPUS/README.md#lepes-3) · [Értelmezési példa: „Szövegként használt kulccsal járd be”](../../../TEMAK/TIPUS/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kulcsként szöveget használj.”

1. Írd fel külön a tömb kulcsának és értékének típusát. Számkulcs szöveggé alakításához gondoskodj következetes formáról.
2. Töltsd fel két nem szomszédos kulccsal és járd be FIRST, majd NEXT segítségével.
3. Az utolsó kulcs után a NEXT eredménye NULL. A kimenetben két elem között egy elválasztónak kell állnia.

---

[← 2. Hiányzó szülő és üres lista](02-2-hianyzo-szulo-es-ures-lista.md) · [Következő → 4. Költség, kategória és módosítás](04-4-koltseg-kategoria-es-modositas.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/PROGRAM/peldak/kurzor.md)
