# 2. Kulcs, egyediség és névhossz

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A szöveg minimális hosszához a LENGTH kifejezést használhatod egy CHECK feltételben. A kötelezőség külön oszlopszabály.

**Szintaktikai kapaszkodó**

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

**Önellenőrzés.** Ha a minimum tíz, próbálj kilenc- és tízkarakteres, illetve hiányzó értéket.

[Részletesen: Kulcs vagy ellenőrzés](../../TABLA/README.md#lepes-2) · [Értelmezési példa: „Kötelező”, „egyedi”, „pozitív”](../../TABLA/PELDAK.md#pelda-2)
