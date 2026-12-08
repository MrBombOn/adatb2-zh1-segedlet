# Lekérdezés

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/SQL/README.md)

Egy táblához kezdd egy `SELECT <oszlop> FROM <tabla>` lekérdezéssel. A `WHERE` egyedi sorokat szűr, az `ORDER BY` rendezi a végeredményt. `DISTINCT` az összes kijelölt oszlop együttes ismétlődését szűri. A `NULL` ismeretlen vagy hiányzó érték. Teszteld `IS NULL`-lal, jeleníts meg alapértéket `NVL(<expr>, <alap>)` vagy `COALESCE` segítségével. Szövegrész keresése `UPPER(<nev>) LIKE '%A%'`. A `BETWEEN` mindkét határt tartalmazza.

**Kapcsolás és összesítés.** Kapcsolj először a kulcson, nézd meg a sorszámot. Majd csoportosíts egy szülőnként. A pár nélküli szülőt a `LEFT JOIN` tartja meg. A jobb oldal feltételét tedd az `ON`-ba, ha a szülőnek akkor is meg kell maradnia, amikor a feltételhez nincs megfelelő gyerek.

A kapcsolás alakja `LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>`, ahol `s` a szülő rövid neve. A csoport kulcsai a `GROUP BY <oszlopok>` részbe kerülnek. A csoport darabszámára például `HAVING COUNT(<gyerek_pk>) >= <minimum>` szűr.

Darabszámhoz `COUNT(<gyerek_pk>)`, feltételes pontozáshoz `SUM(CASE WHEN <feltétel> THEN 1 ELSE 0 END)`. Rendezett felsorolás alakja `LISTAGG(<szöveg>, '<elválasztó>') WITHIN GROUP (ORDER BY <rendezés>)`. A csoport kulcsát és a szűrés szintjét a feladatból állapítsd meg.

`COUNT(*)` a pár nélküli szülő üres kapcsolt sorát is számolná. Több egy-a-többhöz kapcsolatnál a JOIN felszorozhatja a sorokat. Ilyenkor táblaáganként aggregálj kapcsolás előtt. 11gR2 `LISTAGG` szöveghatáránál ORA-01489 jöhet.

**Legelső/legutolsó.** Előbb rendezz zárt belső lekérdezésben, használj egyedi második kulcsot holtversenyre, majd kívül szűrj `WHERE ROWNUM <= <n>`. Ha a kiválasztott szülőhöz minden gyerek kell, a szülőt választod ki először, és utána kapcsolod. `FETCH FIRST` és `LIMIT` helyett ezt használd 11g-ben.

**Csoportérték minden sor mellett.** `SUM(<ertek>) OVER (PARTITION BY <csoport>)` megtartja az eredeti sorokat. `ROW_NUMBER() OVER (PARTITION BY <csoport> ORDER BY <ertek> DESC, <pk>)` sorszámot ad. `RANK` holtverseny után kihagy helyet, `DENSE_RANK` nem. Analitikus eredményre kívül szűrj. Pár hiányára jó a korrelált `NOT EXISTS`, amelyet a szülő kulcsára kapcsolsz.

**Dátum.** Naptári nap kezdete `TRUNC(SYSDATE)`, egy hónappal előbb `ADD_MONTHS(TRUNC(SYSDATE), -1)`. Küszöbnél adj szabályt az egyenlő határra is. A nap soraihoz `<datum> >= <nap> AND <datum> < <nap> + 1`. Fix literál `DATE '2026-12-01'`, megjelenítés `TO_CHAR(<datum>, 'YYYY-MM-DD')`. A DATE órát, percet és másodpercet is tárol.

**Halmaz és CASE.** Azonos számú, kompatibilis oszlopokkal `UNION` egyedivé tesz, `UNION ALL` mindent megtart, `INTERSECT` közös sorokat, `MINUS` az elsőből hiányzó második párjait adja vissza. `CASE WHEN <feltetel> THEN <ertek1> ELSE <ertek2> END` oszlopként is működik.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik adat teljesíti az összetett feltételt?”

1. Bontsd a feltételt külön elemi kérdésekre, és írd fel, AND vagy OR köti-e össze őket.
2. Válassz olyan bemenetet, amelynél csak az első kérdés igaz, majd olyat, amelynél csak a második. Így látható, szükség van-e zárójelre.
3. Küszöbnél teszteld a pontos egyenlőséget, hiányzó adatnál pedig a NULL esetét. A WHERE csak igaz eredménynél tartja meg a sort.

---

[← Táblák és megszorítások](../../TABLA/fogalmak/01-tablak-es-megszoritasok.md) · [Következő → Adatmódosítás](../../ADAT/fogalmak/03-adatmodositas.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
