# 2. Objektumok listája

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
CREATE TYPE <lista> AS TABLE OF <elemtipus>
```

A lista önálló SQL-típus. A SELECT-listában egyetlen megfelelő típusú objektumot képezz minden sorból. BULK COLLECT INTO <lista_valtozo> az összes példányt betölti. Üres gyűjtemény, NULL objektum és egyetlen jelzőelem három különböző eredmény.
