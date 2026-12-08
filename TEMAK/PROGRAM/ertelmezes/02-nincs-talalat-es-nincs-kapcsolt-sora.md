# „Nincs találat” és „nincs kapcsolt sora”

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Egy létező műszernél lehet még nulla mérés. Egy ismeretlen műszer azonosítója esetén szintén nulla mérés adódik. Ha a két esetre külön választ kérnek, a szülő létezését külön olvasással állapítsd meg.

**Kivételkezelő ág kezdete az EXCEPTION után.**

```sql
WHEN NO_DATA_FOUND THEN
```

**A kódrészlet olvasása.** Ez az ág egy sort elváró SELECT INTO üres eredményére használható. Egy GROUP BY nélküli COUNT(*) nulla találat esetén is visszaad egy sort 0 értékkel. Kurzoros FOR üres halmazon egyszerűen nulla iterációt végez.

**Próbáld ki.** Készíts három próbát: ismeretlen szülő, ismert szülő gyermek nélkül, ismert szülő két gyermekkel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy azonosítóhoz egy adatot kérj le.”

1. Döntsd el, hogy a szűrő valóban egyedi-e. Az eredmény oszlopaihoz azonos sorrendű, típushelyes célváltozókat készíts.
2. Rajzold fel az egy, nulla és több eredmény útját. A hiányzó sor más eset, mint az egyetlen sorban tárolt NULL.
3. Egy egyedi kulcs hiányával a hiányágat tesztelheted. Többsoros kivételhez csak olyan gyakorlólekérdezést válassz, mely tényleg több sort adhat.

**Hasonló művelet korábbi lapon:** [PROBA2 / 2. Egy objektumot visszaadó függvény](../../../GYAKORLAS/ZH/proba2/02-2-egy-objektumot-visszaado-fuggveny.md).

---

[← „Adja vissza”, „adja át” és „írja ki”](01-adja-vissza-adja-at-es-irja-ki.md) · [Következő → „A kurzor kezelését az Oracle végezze”](03-a-kurzor-kezeleset-az-oracle-vegezze.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kurzor.md)
