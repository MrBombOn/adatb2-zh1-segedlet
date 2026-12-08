# 3. Névvel ellátott megszorítások

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Írd fel külön az elsődleges kulcsokat, a két tábla közötti hivatkozást, az egyediséget és a pozitivitási szabályt. A névben jelenjen meg a tábla vagy mező és a szabály fajtája.

**Szintaktikai kapaszkodó**

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

**Önellenőrzés.** Próbálj azonos nevet két külön kulccsal, nulla árat és hiányzó szülőre mutató sort. Mindegyik másik szabályt próbál ki.

[Részletesen: Kulcs vagy ellenőrzés](../../TABLA/README.md#lepes-2) · [Értelmezési példa: „Kötelező”, „egyedi”, „pozitív”](../../TABLA/PELDAK.md#pelda-2)
