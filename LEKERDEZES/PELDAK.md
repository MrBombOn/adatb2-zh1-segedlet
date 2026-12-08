# Lekérdezések értelmezése · feladatmondatok példákkal

[Szintaxis és lépések](README.md) · [Minden témakör](../FELISMERES.md)

- [„Minden szülő, akkor is, ha nulla”](#pelda-1)
- [„Csoportonként” és „minden sor mellett”](#pelda-2)
- [„Legalább”, „kevesebb mint”, „csak azok a csoportok”](#pelda-3)
- [„A legutolsóhoz tartozó összes adat”](#pelda-4)

<a id="pelda-1"></a>

## „Minden szülő, akkor is, ha nulla”

Válassz két mintaszülőt. A-hoz két gyermek tartozik, B-hez egy sem. Először nézd meg a kapcsolás eredményét összesítés nélkül. A kétszer jelenik meg, B egyszer, üres gyermekmezőkkel.

```sql
COUNT(g.<kulcs>)
```

**A kódrészlet olvasása.** A GROUP BY után A száma 2, B száma 0. A COUNT(*) B mellett 1-et adna, mert maga a kapcsolt eredménysor létezik. A jobb oldali oszlopra tett WHERE feltétel B-t ki is szűrheti.

**Próbáld ki.** Ha csak a jóváhagyott gyermekeket számolod, teszteld azt a szülőt is, amelyiknek van gyermeke, de egyik sem jóváhagyott.

<a id="pelda-2"></a>

## „Csoportonként” és „minden sor mellett”

Egy csoportban a mért értékek 4, 6 és 10. Csoportonkénti összegnél egy eredménysor kell 20-szal. Minden mérés mellett szereplő csoportösszegnél három sor kell, mindegyiken 20-szal.

```sql
SUM(<ertek>) OVER (PARTITION BY <csoport>)
```

**A kódrészlet olvasása.** Az OVER megtartja a bemeneti sorokat. A PARTITION BY megadja, melyik sorokból képezzen közös összeget. Sorszámhoz a csoporton belüli rendezés iránya és holtversenye is számít.

**Próbáld ki.** Számold meg a kimeneti sorokat is. Az összeg mindkét változatban lehet helyes, miközben az eredmény szerkezete hibás.

<a id="pelda-3"></a>

## „Legalább”, „kevesebb mint”, „csak azok a csoportok”

A sor tulajdonságát a csoportképzés előtt, az elkészült csoport méretét utána lehet szűrni. A névben szereplő betű sorjellemző. A kapcsolódó sorok darabszáma csoportjellemző.

```sql
HAVING COUNT(<kulcs>) < <hatar>
```

**A kódrészlet olvasása.** Ha a határ 3, a 2 bekerül, a 3 kiesik. Legalább 3 esetén a 3 is bekerül. Ha a 0 is értelmes csoport, a kapcsolás módját még a HAVING megírása előtt döntsd el.

**Próbáld ki.** Próbálj 0, 2 és 3 találatot. Ha a nulla eltűnik, először a JOIN-t vizsgáld meg.

<a id="pelda-4"></a>

## „A legutolsóhoz tartozó összes adat”

Külön kérdés, melyik szülő nyer, és hány kapcsolt sora van. Ha az első lépésben már szétszorzod a szülőt a gyerekekkel, egy utólagos sorkorlát levághatja a nyertes második gyermekét.

```sql
ORDER BY <nev> DESC, <egyedi_kulcs>
```

**A kódrészlet olvasása.** Ez a jelöltek belső rendezése. A kívánt darabszámot kívül korlátozd, utána kapcsolj a kiválasztott szülőhöz. Névlista összefűzésénél a LISTAGG saját rendezése az elemek sorrendjét adja, a végső ORDER BY a kimeneti sorokét.

**Próbáld ki.** Két azonos nevű szülővel, majd egy kétgyerekes nyertessel próbáld. Az eredmény legyen megismételhető.
