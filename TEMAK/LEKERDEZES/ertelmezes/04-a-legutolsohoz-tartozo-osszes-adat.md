# „A legutolsóhoz tartozó összes adat”

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Külön kérdés, melyik szülő nyer, és hány kapcsolt sora van. Ha az első lépésben már szétszorzod a szülőt a gyerekekkel, egy utólagos sorkorlát levághatja a nyertes második gyermekét.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/nezet.md)

```sql
ORDER BY <nev> DESC, <egyedi_kulcs>
```

**A kódrészlet olvasása.** Ez a jelöltek belső rendezése. A kívánt darabszámot kívül korlátozd, utána kapcsolj a kiválasztott szülőhöz. Névlista összefűzésénél a LISTAGG saját rendezése az elemek sorrendjét adja, a végső ORDER BY a kimeneti sorokét.

**Próbáld ki.** Két azonos nevű szülővel, majd egy kétgyerekes nyertessel próbáld. Az eredmény legyen megismételhető.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Válassz egy nyertest, utána mutasd az összes hozzá tartozó sort.”

1. A jelölteket először a szülőtáblából válogasd. A kiválasztás idején egy jelölt egy sor legyen.
2. A rendezett belső eredményből korlátozz kívül. A kiválasztott kulcshoz csak ezután add hozzá a gyermeksorokat.
3. Ha a győztesnek három gyereke van, három részletsort várj. Egy gyerek visszaadása arra utalhat, hogy a korlátozás túl későn történt.

**Hasonló művelet korábbi lapon:** [ZH1 / 8. Utolsó megfelelő szülő az összes gyerekével](../../../GYAKORLAS/ZH/zh1/08-8-utolso-megfelelo-szulo-az-osszes-gyerekevel.md).

---

[← „Legalább”, „kevesebb mint”, „csak azok a csoportok”](03-legalabb-kevesebb-mint-csak-azok-a-csoportok.md) · [Következő → Lekérdezések értelmezése · feladatmondatok példákkal](../PELDAK.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/nezet.md)
