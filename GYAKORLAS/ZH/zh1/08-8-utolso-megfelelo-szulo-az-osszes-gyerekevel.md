# 8. Utolsó megfelelő szülő az összes gyerekével

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Először csak a szülők neveit szűrd a megadott betűre. Közülük válaszd ki rendezéssel a nyertest. Most térj vissza a teljes adatkéréshez, és döntsd el, melyik oldalnak kell pár nélkül is megmaradnia.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
ORDER BY <nev> DESC, <kulcs>
-- a külső lekérdezésben:
WHERE ROWNUM <= <darab>
```

A két rész más-más lekérdezési szintre kerül. Előbb szűrd és rendezd a jelölteket, majd kívül válaszd ki a darabszámot. Ha a nyerteshez minden kapcsolt sor kell, a kiválasztás után kapcsolj.

**Önellenőrzés.** Ha a nyertesnek két gyereke van, mindkettőt lásd. Ha egy sincs, maga a nyertes akkor is megjelenik.

[Részletesen: Rendezett első sor](../../../TEMAK/LEKERDEZES/README.md#lepes-4) · [Értelmezési példa: „A legutolsóhoz tartozó összes adat”](../../../TEMAK/LEKERDEZES/PELDAK.md#pelda-4)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Válassz egy nyertest, utána mutasd az összes hozzá tartozó sort.”

1. A jelölteket először a szülőtáblából válogasd. A kiválasztás idején egy jelölt egy sor legyen.
2. A rendezett belső eredményből korlátozz kívül. A kiválasztott kulcshoz csak ezután add hozzá a gyermeksorokat.
3. Ha a győztesnek három gyereke van, három részletsort várj. Egy gyerek visszaadása arra utalhat, hogy a korlátozás túl későn történt.

---

[← 7. Összesítő nézet](07-7-osszesito-nezet.md) · [Következő → ZH1 pót · könyvtári feladattípusok](../zh1-pot.md) · bérlések és csomagállapot](../zh2-pot/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
