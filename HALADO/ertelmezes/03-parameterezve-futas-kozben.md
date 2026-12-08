# „Paraméterezve, futás közben”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

A feladat bemenete érték vagy adatbázis-azonosító lehet. Szűrésnél a státusz és egy összeghatár érték. A SQL szövegbe a bind helyét írod, a tényleges adatot a USING listába teszed.

```sql
OPEN <kurzor> FOR <sql_szoveg> USING <elso_ertek>, <masodik_ertek>;
```

**A kódrészlet olvasása.** Az első bindhez az első megadott érték tartozik. A FETCH célváltozói ezzel szemben a kimeneti oszlopok sorrendjét követik. Írj két külön listát a kétféle sorrendhez.

**Próbáld ki.** Próbálj olyan bemenetet, ahol az első szűrő több sort talál, de a második egyet sem. Ekkor nulla kimeneti sort vársz, sikeresen lezárt kurzorral.
