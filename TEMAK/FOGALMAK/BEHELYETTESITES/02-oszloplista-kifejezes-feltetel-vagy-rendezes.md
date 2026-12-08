# Oszloplista, kifejezés, feltétel vagy rendezés?

[Vissza a START döntési pontjához](../../../START/README.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

- `<oszloplista>` például `id, nev, nap`. Beszúrásnál ha az első helyen az ID áll, az első érték oda kerül. A darabszámot és a típusokat balról jobbra párosítsd.
- `<kifejezés>` lehet egy oszlop, számítás vagy függvényhívás: `ertek`, `ertek * 1.15`, `ROUND(ertek, 2)`. A 2 itt a tizedesjegyek kívánt száma. UPDATE bal oldalán a céloszlop, jobb oldalán az új érték kifejezése áll.
- `WHERE <feltétel>` például `ertek >= 10`, `nap IS NULL`, `UPPER(nev) LIKE '%AB%'`. A százalék tetszőleges hosszúságú karaktersort, az aláhúzás egy karaktert helyettesít. Szövegdarabot idézőjelek közé tegyél.
- `ON <kapcsolat>` például `m.muszer_id = g.id`. A két oszlop azonos üzleti kulcsot jelöljön. Két táblában az `id` névegyezés önmagában nem alap a kapcsolásra.
- `GROUP BY <kulcsok>` például `muhely_id, nap`. Ha minden nap órái egy csoportba tartoznak, a `TRUNC(nap)` kifejezést vizsgáld. A HAVING-ba csoportfeltétel kerülhet, például `COUNT(*) >= 2`.
- `ORDER BY <rendezés>` például `ertek DESC, id ASC`. Először a nagyobb érték kerül előre, egyezéskor a kisebb azonosító. A `LISTAGG(nev, ' / ')` második argumentuma a nevek közé írt karakterlánc.

**Összetett feltétel.** A `tipus = 'A' OR tipus = 'B' AND aktiv = 1` esetén az AND köt erősebben. Ha az aktív állapot mindkét típusnál szükséges, ezt zárójellel vagy `tipus IN ('A','B') AND aktiv = 1` alakkal fejezd ki. Tesztelj inaktív A-t is.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Több érték több céloszlopba.”

1. Számozd meg a céloszlopokat balról jobbra.
2. Minden oszlop alá írj egy típust és egy elfogadható értéket.
3. Cserélj fel gondolatban két azonos típusú mezőt. Az utasítás lefuthatna, mégis hibás helyre kerülne az adat.

---

[← Nevet kér vagy adatot?](01-nevet-ker-vagy-adatot.md) · [Következő → Dátumot, típust vagy formátumot vár?](03-datumot-tipust-vagy-formatumot-var.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
