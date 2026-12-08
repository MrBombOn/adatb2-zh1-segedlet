# 2. Kulcs vagy ellenőrzés

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Csak megengedett érték legyen, minden szabálynak legyen neve.”

1. Írj minden szabályhoz egy adatot, amely átlépné. A duplikált azonosító és a hiányzó szülő két külön próba.
2. A saját megszorításnevet a CONSTRAINT után írd, majd a kulcsot vagy a feltételt a szabály típusához illeszd.
3. Idegen kulcsnál előbb legyen hivatkozható szülőkulcs. Próbálj érvényes szülőt, majd ugyanabban a gyermekmezőben egy nem létező kulcsot.

**Hasonló művelet korábbi lapon:** [ZH1 / 3. Névvel ellátott megszorítások](../../ZH/zh1/03-3-nevvel-ellatott-megszoritasok.md) · [ZH1-POT / 2. Kulcs, egyediség és névhossz](../../ZH/zh1-pot/03-2-kulcs-egyediseg-es-nevhossz.md).
