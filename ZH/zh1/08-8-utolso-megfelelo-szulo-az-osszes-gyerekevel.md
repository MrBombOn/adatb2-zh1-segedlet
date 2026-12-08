# 8. Utolsó megfelelő szülő az összes gyerekével

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Először csak a szülők neveit szűrd a megadott betűre. Közülük válaszd ki rendezéssel a nyertest. Most térj vissza a teljes adatkéréshez, és döntsd el, melyik oldalnak kell pár nélkül is megmaradnia.

**Szintaktikai kapaszkodó**

```sql
ORDER BY <nev> DESC, <kulcs>
-- a külső lekérdezésben:
WHERE ROWNUM <= <darab>
```

A két rész más-más lekérdezési szintre kerül. Előbb szűrd és rendezd a jelölteket, majd kívül válaszd ki a darabszámot. Ha a nyerteshez minden kapcsolt sor kell, a kiválasztás után kapcsolj.

**Önellenőrzés.** Ha a nyertesnek két gyereke van, mindkettőt lásd. Ha egy sincs, maga a nyertes akkor is megjelenik.

[Részletesen: Rendezett első sor](../../LEKERDEZES/README.md#lepes-4) · [Értelmezési példa: „A legutolsóhoz tartozó összes adat”](../../LEKERDEZES/PELDAK.md#pelda-4)
