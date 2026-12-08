# 3. Zárolt módosítás és továbbadott hiba

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A célrekord azonosítása és zárolása előzze meg a módosítást. A bemenet érvényességét ellenőrizd. Külön kezeld a hiányt, a hibás üzleti értéket és a váratlan hibát. A naplózáshoz gondolj a paraméterekre és az eljárás nevére.

**Szintaktikai kapaszkodó**

```sql
FOR UPDATE
PRAGMA EXCEPTION_INIT(<nev>, <negativ_kod>);
```

A FOR UPDATE az érintett rekordot kiválasztó SELECT végére kerül. A külön szereplő PRAGMA a deklarációba kerül és hibanevet társít kódhoz. Azonos rekord két munkamenetes módosításával vizsgáld a zárat. A tranzakció lezárása oldja fel.

**Önellenőrzés.** Két külön kapcsolatból ugyanazt a sort próbáld módosítani. Sikertelen validáláskor nézd meg a tárolt értéket és a hívóhoz jutó hibakódot.

[Részletesen: Zárolás és hiba](../../HALADO/README.md#lepes-2) · [Értelmezési példa: „Más tranzakció ne módosíthassa” és „dobd tovább”](../../HALADO/PELDAK.md#pelda-2)
