# 5. Ismételhető előkészítés

[Vissza a START döntési pontjához](../../../START/01-sema.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/sema.md)

```sql
PRAGMA EXCEPTION_INIT(<kivetel>, -1918);
```

Csak külön kért törlésnél, eldobható gyakorlósémában használd. Admin kapcsolatban ellenőrizd a célnevet. A hiányzó felhasználó hibáját nevesített kivételhez lehet kötni. Egyéb hiba állítsa meg a folyamatot. A DROP USER ... CASCADE a séma objektumait is törli.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Futtatható legyen akkor is, ha már létezik.”

1. Azonosítsd az ismételhető művelet határát. Az egyszeri séma-előkészítést és a többszöri adatbetöltést válaszd szét.
2. Feljegyzésben kövesd végig a hiányzó és a létező objektum ágát. Csak az előírt hiányhibát kezeld.
3. Újrafuttatáskor az elvárt végállapotot vizsgáld. Megőrzendő adatoknál a régi sor kulcsát és mezőit is ellenőrizd.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 0. Séma és jogok](../../../GYAKORLAS/ZH/zh1-pot/01-0-sema-es-jogok.md) · [ZH1-POTPOT / 0. Ismételhető séma-előkészítés](../../../GYAKORLAS/ZH/zh1-potpot/01-0-ismetelheto-sema-elokeszites.md).

---

[← 4. Kapcsolatváltás és próba](04-4-kapcsolatvaltas-es-proba.md) · [Következő → Séma és jogosultság · feladatmondatok példákkal](../ertelmezes/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/sema.md)
