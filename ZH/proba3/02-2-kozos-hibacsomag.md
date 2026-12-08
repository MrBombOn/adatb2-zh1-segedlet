# 2. Közös hibacsomag

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Rendelj külön nevet a nem található adat, az érvénytelen érték és az általános alkalmazáshiba kódjához. A hívó programnak ismernie kell ezeket a neveket, ezért gondold át a láthatóságukat.

**Szintaktikai kapaszkodó**

```sql
FOR UPDATE
PRAGMA EXCEPTION_INIT(<nev>, <negativ_kod>);
```

A FOR UPDATE az érintett rekordot kiválasztó SELECT végére kerül. A külön szereplő PRAGMA a deklarációba kerül és hibanevet társít kódhoz. Azonos rekord két munkamenetes módosításával vizsgáld a zárat. A tranzakció lezárása oldja fel.

**Önellenőrzés.** A deklarált név és a kiváltott numerikus kód párját hasonlítsd össze. Két külön ok ne kapja meg véletlenül ugyanazt a kódot.

[Részletesen: Zárolás és hiba](../../HALADO/README.md#lepes-2) · [Értelmezési példa: „Más tranzakció ne módosíthassa” és „dobd tovább”](../../HALADO/PELDAK.md#pelda-2)
