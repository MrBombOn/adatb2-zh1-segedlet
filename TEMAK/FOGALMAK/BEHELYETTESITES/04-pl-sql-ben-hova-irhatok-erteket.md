# PL/SQL-ben hová írhatok értéket?

[Vissza a START döntési pontjához](../../../START/README.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

```sql
v_ertek meres.ertek%TYPE;
v_sor   meres%ROWTYPE;
```

Ezek a deklarációs részbe kerülnek. Az első változó egyetlen oszlop típusát követi. A második egy teljes sor mezőit tartalmazza. A `v_sor.ertek` ennek egy mezője. A végrehajtható részben értékadásra `v_ertek := 8;`, összehasonlításra `v_ertek = 8` való.

| Hely | Elfogadható behelyettesítés | Tipikus tévedés |
|---|---|---|
| `SELECT ... INTO <cél>` | Előre deklarált, megfelelő típusú változók, a SELECT-lista sorrendjében | Szövegliterál vagy felcserélt célváltozók. |
| `INSERT INTO <cél>` | Létező céltábla és opcionális oszloplista | Változónevet használsz táblanév helyett. |
| `RETURN <érték>` függvényben | A visszatérési típushoz illő literál, változó, objektum vagy lista | Csak konzolra írod az eredményt. |
| `p_adat IN NUMBER` hívásakor | Számliterál, változó vagy számértékű kifejezés | A beolvasandó oszlopot és a formális paramétert azonosan nevezed el, majd véletlenül az oszlopot önmagával hasonlítod össze. |
| `p_jel OUT VARCHAR2` hívásakor | Megfelelő hosszú, írható PL/SQL változó | Literált adsz át, például `'kesz'`. A hívott program ide nem tud visszaírni. |
| `<lista>(<index>)` | Nested table esetén létező egész index. Szövegkulcsú asszociatív tömbnél például `'M07'` | Új nested table elemhez inicializálás vagy EXTEND hiányzik. |

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Adja vissza az értéket, vagy írja ki?”

1. A függvény deklarált visszatérési típusát, az eljárás OUT paraméterét és a konzolos üzenetet jelöld három külön kimenetként.
2. OUT paraméterhez írható hívói változót adj. Kiírásnál nyisd meg a megfelelő kapcsolat outputját.
3. A hívás után olvasd vissza az eredményt onnan, ahová a feladat kéri. A megjelent üzenet önmagában nem igazolja, hogy az OUT érték beállt.

---

[← Dátumot, típust vagy formátumot vár?](03-datumot-tipust-vagy-formatumot-var.md) · [Következő → Dinamikus SQL, alkalmazáshiba és job](05-dinamikus-sql-alkalmazashiba-es-job.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
