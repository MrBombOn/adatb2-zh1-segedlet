# 1. Automatikus kulcsok a betöltés előtt

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Inicializálás után táblánként írd fel az előírt kezdőértéket. A betöltő szkript hivatkozásai ezekre épülnek. Ellenőrizd a CREATE TRIGGER jogosultságot, majd minden trigger fordítási állapotát a betöltés előtt.

**Szintaktikai kapaszkodó**

```sql
START WITH <kezdet> INCREMENT BY <lepes>
BEFORE INSERT ON <tabla> FOR EACH ROW
```

Az első rész a szekvenciáé, a második a triggeré. A triggerben :NEW.<id> az érkező sor kulcsa. A szekvencia NEXTVAL hívása elfogyaszt egy értéket, ezért a kezdőérték próbájához az első beszúrt sort vizsgáld.

**Önellenőrzés.** A szekvencia előzetes fogyasztása eltolja a kulcsokat. A tényleges első beszúrt rekordot és az idegen kulcsokat ellenőrizd.

[Részletesen: Szekvencia és trigger](../../HALADO/README.md#lepes-1) · [Értelmezési példa: „A betöltő szkript érintetlenül futtatható legyen”](../../HALADO/PELDAK.md#pelda-1)
