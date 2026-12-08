# 2. Háromféle kimenet

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/kurzor.md)

```sql
RETURN <ertek>;
<p_kimenet> := <ertek>;
DBMS_OUTPUT.PUT_LINE(<szoveg>);
```

Az első sor függvényérték, a második OUT paraméterhez rendelés, a harmadik konzolos üzenet. A feladat igéje alapján válassz. Az OUT helyére a hívó változót ad, így az eljárás befejezése után is eléri az eredményt.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Adja vissza az értéket, vagy írja ki?”

1. A függvény deklarált visszatérési típusát, az eljárás OUT paraméterét és a konzolos üzenetet jelöld három külön kimenetként.
2. OUT paraméterhez írható hívói változót adj. Kiírásnál nyisd meg a megfelelő kapcsolat outputját.
3. A hívás után olvasd vissza az eredményt onnan, ahová a feladat kéri. A megjelent üzenet önmagában nem igazolja, hogy az OUT érték beállt.

---

[← 1. Egy sor és kivételek](01-1-egy-sor-es-kivetelek.md) · [Következő → 3. Kurzoros bejárás](03-3-kurzoros-bejaras.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kurzor.md)
