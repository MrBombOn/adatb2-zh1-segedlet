# 2. Kulcs vagy ellenőrzés

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.
