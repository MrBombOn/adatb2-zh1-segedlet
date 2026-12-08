# 4. Rendezett első sor

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
ORDER BY <nev> DESC, <kulcs>
-- a külső lekérdezésben:
WHERE ROWNUM <= <darab>
```

A két rész más-más lekérdezési szintre kerül. Előbb szűrd és rendezd a jelölteket, majd kívül válaszd ki a darabszámot. Ha a nyerteshez minden kapcsolt sor kell, a kiválasztás után kapcsolj.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Válassz egy nyertest, utána mutasd az összes hozzá tartozó sort.”

1. A jelölteket először a szülőtáblából válogasd. A kiválasztás idején egy jelölt egy sor legyen.
2. A rendezett belső eredményből korlátozz kívül. A kiválasztott kulcshoz csak ezután add hozzá a gyermeksorokat.
3. Ha a győztesnek három gyereke van, három részletsort várj. Egy gyerek visszaadása arra utalhat, hogy a korlátozás túl későn történt.

**Hasonló művelet korábbi lapon:** [ZH1 / 8. Utolsó megfelelő szülő az összes gyerekével](../../ZH/zh1/08-8-utolso-megfelelo-szulo-az-osszes-gyerekevel.md).
