# Trigger, zárolás, dinamikus SQL és job

## Több műveletet egy tranzakcióban kell összefogni?

A lapon először a szükséges táblákat és a naplózó csomagot találod. Próbáld ki előbb az érvényes módosítást, majd a NULL bemenetet és a második kapcsolatból kért zárat. [Teljes példa, futtatás és várt eredmény →](../PELDATAR/modositas.md)

[Szintaxis műveletenként](lepesek/README.md) · [Feladatmondatok értelmezése](ertelmezes/README.md) · [Hibakód alapján keresek](../HIBAKERESO.md)

**Ha ilyesmit olvasol:** Automatikus kulcs; párhuzamos módosítás; futáskor felépített lekérdezés; ütemezés.

Előbb ellenőrizd a függőségeket és a futtató séma jogait. Az adatot módosító rész kipróbálható a job létrehozása előtt.

[Feladatmondatok részletes levezetése és próbák](PELDAK.md)

## Ugrás a szükséges lépéshez

- [Szekvencia és trigger](#lepes-1)
- [Zárolás és hiba](#lepes-2)
- [Bind és több eredménysor](#lepes-3)
- [Ütemező](#lepes-4)

[Mappa megnyitása](lepesek/README.md)

<a id="lepes-1"></a>

[1. Szekvencia és trigger](lepesek/01-1-szekvencia-es-trigger.md)

<a id="lepes-2"></a>

[2. Zárolás és hiba](lepesek/02-2-zarolas-es-hiba.md)

<a id="lepes-3"></a>

[3. Bind és több eredménysor](lepesek/03-3-bind-es-tobb-eredmenysor.md)

<a id="lepes-4"></a>

[4. Ütemező](lepesek/04-4-utemezo.md)

## Hogyan válassz aloldalt?

Először a kért kimenet alapján válassz témát. Ha egy szó vagy paraméter jelentése hiányzik, kezdd a behelyettesítési példával. Összetett kérésnél egy kisebb művelet eredményét ellenőrizd, mielőtt hozzáadod a következőt.

**Két belépési pont**

- [Összetett műveletek · feladatmondatok példákkal](PELDAK.md)

---

[← Adatbázisok 2 · Oracle 11g](../README.md) · [Következő → Trigger, zárolás, dinamikus SQL és job](lepesek/README.md) · [Elakadtam](../HIBAKERESO.md) · [Gyakorlópélda](../PELDATAR/kereso.md)
