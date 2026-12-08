# „Nincs találat” és „nincs kapcsolt sora”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Egy létező műszernél lehet még nulla mérés. Egy ismeretlen műszer azonosítója esetén szintén nulla mérés adódik. Ha a két esetre külön választ kérnek, a szülő létezését külön olvasással állapítsd meg.

```sql
WHEN NO_DATA_FOUND THEN
```

**A kódrészlet olvasása.** Ez az ág egy sort elváró SELECT INTO üres eredményére használható. Egy GROUP BY nélküli COUNT(*) nulla találat esetén is visszaad egy sort 0 értékkel. Kurzoros FOR üres halmazon egyszerűen nulla iterációt végez.

**Próbáld ki.** Készíts három próbát: ismeretlen szülő, ismert szülő gyermek nélkül, ismert szülő két gyermekkel.
