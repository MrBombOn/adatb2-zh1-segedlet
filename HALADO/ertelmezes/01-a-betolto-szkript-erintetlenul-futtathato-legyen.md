# „A betöltő szkript érintetlenül futtatható legyen”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Olvasd el, mely tábláknál hagyja el az INSERT az azonosítót, és mely későbbi sorok hivatkoznak az így keletkező értékre. Táblánként külön ellenőrizd a kezdőértéket és a lefordult trigger státuszát.

```sql
<szekvencia>.NEXTVAL
```

**A kódrészlet olvasása.** Minden hívás értéket fogyaszt. Ha egy mintaszekvencia 50-től indul, egy előzetes próbahívás után az első tényleges beszúrás már 51-et kaphat. A ROLLBACK az elfogyasztott sorszámot nem állítja vissza.

**Próbáld ki.** Tiszta gyakorlósémában a beszúrt első rekord azonosítóját olvasd vissza. Ezután ellenőrizd, hogy a kapcsolt rekord valóban rá hivatkozik.
