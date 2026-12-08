# 1. Automatikus kulcsok a betöltés előtt

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Inicializálás után táblánként írd fel az előírt kezdőértéket. A betöltő szkript hivatkozásai ezekre épülnek. Ellenőrizd a CREATE TRIGGER jogosultságot, majd minden trigger fordítási állapotát a betöltés előtt.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/HALADO/peldak/trigger.md)

```sql
START WITH <kezdet> INCREMENT BY <lepes>
BEFORE INSERT ON <tabla> FOR EACH ROW
```

Az első rész a szekvenciáé, a második a triggeré. A triggerben :NEW.<id> az érkező sor kulcsa. A szekvencia NEXTVAL hívása elfogyaszt egy értéket, ezért a kezdőérték próbájához az első beszúrt sort vizsgáld.

**Önellenőrzés.** A szekvencia előzetes fogyasztása eltolja a kulcsokat. A tényleges első beszúrt rekordot és az idegen kulcsokat ellenőrizd.

[Részletesen: Szekvencia és trigger](../../../TEMAK/HALADO/README.md#lepes-1) · [Értelmezési példa: „A betöltő szkript érintetlenül futtatható legyen”](../../../TEMAK/HALADO/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az azonosító beszúráskor keletkezzen.”

1. Táblánként ellenőrizd, melyik kulcsot és melyik szekvenciát párosítod. A kezdőértéket még betöltés előtt állítsd be.
2. A sortrigger fordítását az első INSERT előtt ellenőrizd. A NEXTVAL próbából történő meghívása is elfogyaszt egy értéket.
3. Az első ténylegesen beszúrt sort kérdezd le. Utána nézd meg, hogy a kapcsolt tesztsor ugyanarra a kulcsra mutat-e.

---

[← Próba ZH3 · összetett adatbázis-műveletek](README.md) · [Következő → 2. Közös hibacsomag](02-2-kozos-hibacsomag.md) · [Következő → 2. Közös hibacsomag](02-2-kozos-hibacsomag.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/trigger.md)
