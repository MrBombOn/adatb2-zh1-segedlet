# 2. Megszorítások utólag

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A táblák létrehozása után add hozzá az előírt kulcsokat, egyediséget és értékszabályt. Hivatkozott kulcsot az idegen kulcs előtt hozz létre.

**Szintaktikai kapaszkodó**

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

**Önellenőrzés.** Nézd meg a szabályok nevét a USER_CONSTRAINTS nézetben. A nulla távolságot próbáld ki.

[Részletesen: Kulcs vagy ellenőrzés](../../TABLA/README.md#lepes-2) · [Értelmezési példa: „Kötelező”, „egyedi”, „pozitív”](../../TABLA/PELDAK.md#pelda-2)
