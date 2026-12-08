# 3. Kurzoros bejárás

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
CURSOR <kurzor> IS <lekerdezes>;
FOR r IN <kurzor> LOOP
```

Első sor a deklarációba, második a végrehajtható részbe kerül. Az r egy eredménysor, a mezőt r.<oszlop> formában éred el. A ciklust END LOOP zárja. Implicit kurzoros FOR esetében a név helyén a zárójelezett lekérdezés áll.
