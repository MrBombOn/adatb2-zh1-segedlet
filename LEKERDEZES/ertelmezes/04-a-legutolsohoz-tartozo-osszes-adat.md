# „A legutolsóhoz tartozó összes adat”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Külön kérdés, melyik szülő nyer, és hány kapcsolt sora van. Ha az első lépésben már szétszorzod a szülőt a gyerekekkel, egy utólagos sorkorlát levághatja a nyertes második gyermekét.

```sql
ORDER BY <nev> DESC, <egyedi_kulcs>
```

**A kódrészlet olvasása.** Ez a jelöltek belső rendezése. A kívánt darabszámot kívül korlátozd, utána kapcsolj a kiválasztott szülőhöz. Névlista összefűzésénél a LISTAGG saját rendezése az elemek sorrendjét adja, a végső ORDER BY a kimeneti sorokét.

**Próbáld ki.** Két azonos nevű szülővel, majd egy kétgyerekes nyertessel próbáld. Az eredmény legyen megismételhető.
