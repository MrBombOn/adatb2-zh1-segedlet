# 3. Zárolt módosítás és továbbadott hiba

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A célrekord azonosítása és zárolása előzze meg a módosítást. A bemenet érvényességét ellenőrizd. Külön kezeld a hiányt, a hibás üzleti értéket és a váratlan hibát. A naplózáshoz gondolj a paraméterekre és az eljárás nevére.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/HALADO/peldak/modositas.md)

```sql
FOR UPDATE
PRAGMA EXCEPTION_INIT(<nev>, <negativ_kod>);
```

A FOR UPDATE az érintett rekordot kiválasztó SELECT végére kerül. A külön szereplő PRAGMA a deklarációba kerül és hibanevet társít kódhoz. Azonos rekord két munkamenetes módosításával vizsgáld a zárat. A tranzakció lezárása oldja fel.

**Önellenőrzés.** Két külön kapcsolatból ugyanazt a sort próbáld módosítani. Sikertelen validáláskor nézd meg a tárolt értéket és a hívóhoz jutó hibakódot.

[Részletesen: Zárolás és hiba](../../../TEMAK/HALADO/README.md#lepes-2) · [Értelmezési példa: „Más tranzakció ne módosíthassa” és „dobd tovább”](../../../TEMAK/HALADO/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Másik tranzakció ne tudja közben átírni.”

1. Válassz ki egy azonosítót két külön munkamenethez. Az elsőben a célzott sor olvasásával együtt kérd a zárat.
2. A másodikból ugyanazt a kulcsot próbáld meg. A NOWAIT azonnal jelez, a sima zárolás várakozhat.
3. Zárd le az első tranzakciót, majd ismételd meg a második próbát. Egy másik kulccsal végzett próba segít elkülöníteni a sorok hatását.

---

[← 2. Közös hibacsomag](02-2-kozos-hibacsomag.md) · [Következő → 4. Dinamikus lekérdezés két bemenettel](04-4-dinamikus-lekerdezes-ket-bemenettel.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/modositas.md)
