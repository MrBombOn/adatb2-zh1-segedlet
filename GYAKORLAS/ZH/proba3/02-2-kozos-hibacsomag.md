# 2. Közös hibacsomag

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Rendelj külön nevet a nem található adat, az érvénytelen érték és az általános alkalmazáshiba kódjához. A hívó programnak ismernie kell ezeket a neveket, ezért gondold át a láthatóságukat.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/HALADO/peldak/naplo.md)

```sql
FOR UPDATE
PRAGMA EXCEPTION_INIT(<nev>, <negativ_kod>);
```

A FOR UPDATE az érintett rekordot kiválasztó SELECT végére kerül. A külön szereplő PRAGMA a deklarációba kerül és hibanevet társít kódhoz. Azonos rekord két munkamenetes módosításával vizsgáld a zárat. A tranzakció lezárása oldja fel.

**Önellenőrzés.** A deklarált név és a kiváltott numerikus kód párját hasonlítsd össze. Két külön ok ne kapja meg véletlenül ugyanazt a kódot.

[Részletesen: Zárolás és hiba](../../../TEMAK/HALADO/README.md#lepes-2) · [Értelmezési példa: „Más tranzakció ne módosíthassa” és „dobd tovább”](../../../TEMAK/HALADO/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Külön kódot kapjon a hibás adat és a hiányzó rekord.”

1. Írj két próbát: egy hiányzó azonosítót és egy létező azonosítót érvénytelen bemenettel. Mindkét esethez rendeld hozzá az elvárt kódot.
2. A deklarált kivételhez kapcsolt számot egyeztesd a ténylegesen kiváltott hibával. A kezelők között a neve szerint felismert eset előzze meg az általános ágat.
3. A hívó oldalán ellenőrizd a kódot is. A konzolos szöveg helyessége mellett a hívás sikeres vagy hibás befejezése külön megfigyelés.

---

[← 1. Automatikus kulcsok a betöltés előtt](01-1-automatikus-kulcsok-a-betoltes-elott.md) · [Következő → 3. Zárolt módosítás és továbbadott hiba](03-3-zarolt-modositas-es-tovabbadott-hiba.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/naplo.md)
