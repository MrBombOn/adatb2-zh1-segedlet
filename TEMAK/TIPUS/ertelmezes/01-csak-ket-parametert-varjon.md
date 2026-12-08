# „Csak két paramétert várjon”

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Írd fel az összes tárolt attribútumot az egyik oszlopba, a bemeneteket a másikba. Egy mintacímkéhez lehet két bemenet, például név és jel, miközben az objektum harmadik mezője az induló sorszám.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/objektum.md)

```sql
SELF.<attributum> := <parameter>;
```

**A kódrészlet olvasása.** A bal oldal az épülő példány mezője. A jobb oldal érkezhet paraméterből vagy egy előírt alapértékből. A konstruktor fejléce és törzse ugyanazokat a bemeneteket használja.

**Próbáld ki.** Két eltérő bemenettel készíts két példányt. A változó mezők térjenek el, az előírt alapérték mindkettőben egyezzen.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kevesebb bemenetből állíts elő teljes objektumot.”

1. Két oszlopba írd a konstruktor bemeneteit és a létrejövő attribútumokat. Minden attribútumhoz jelöld az adatforrást.
2. A típus deklarációjában és törzsében egyeztesd az aláírást. Az attribútumra SELF.<mező> alakban hivatkozhatsz.
3. Egy példányon ellenőrizd külön a bemenetből másolt és az alapértékkel beállított mezőt.

**Hasonló művelet korábbi lapon:** [PROBA2 / 1. Típus és paraméter nélküli konstruktor](../../../GYAKORLAS/ZH/proba2/01-1-tipus-es-parameter-nelkuli-konstruktor.md) · [ZH2 / 1. Objektum, rövid konstruktor és listatípus](../../../GYAKORLAS/ZH/zh2/01-1-objektum-rovid-konstruktor-es-listatipus.md).

---

[← Objektumok és listák · feladatmondatok példákkal](README.md) · [Következő → „Listát adjon vissza” és „pontosan egy jelzőelem”](02-listat-adjon-vissza-es-pontosan-egy-jelzoelem.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/objektum.md)
