# 0. Séma és jogok

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Nézd meg, létezik-e a megadott gyakorlóséma, és melyik kapcsolattal végezhető az előkészítés. A saját objektumokat az új kapcsolatban hozd létre.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/SEMA/peldak/sema.md)

```sql
PRAGMA EXCEPTION_INIT(<kivetel>, -1918);
```

Csak külön kért törlésnél, eldobható gyakorlósémában használd. Admin kapcsolatban ellenőrizd a célnevet. A hiányzó felhasználó hibáját nevesített kivételhez lehet kötni. Egyéb hiba állítsa meg a folyamatot. A DROP USER ... CASCADE a séma objektumait is törli.

**Önellenőrzés.** Olvasd vissza a felhasználó nevét.

[Részletesen: Ismételhető előkészítés](../../../TEMAK/SEMA/README.md#lepes-5) · [Értelmezési példa: „Ha már létezik” vagy „bármennyiszer futtatható”](../../../TEMAK/SEMA/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Futtatható legyen akkor is, ha már létezik.”

1. Azonosítsd az ismételhető művelet határát. Az egyszeri séma-előkészítést és a többszöri adatbetöltést válaszd szét.
2. Feljegyzésben kövesd végig a hiányzó és a létező objektum ágát. Csak az előírt hiányhibát kezeld.
3. Újrafuttatáskor az elvárt végállapotot vizsgáld. Megőrzendő adatoknál a régi sor kulcsát és mezőit is ellenőrizd.

**Hasonló művelet korábbi lapon:** [ZH1-POTPOT / 0. Ismételhető séma-előkészítés](../zh1-potpot/01-0-ismetelheto-sema-elokeszites.md).

---

[← ZH1 pót · könyvtári feladattípusok](README.md) · [Következő → 1. Szülő és eseménytábla](02-1-szulo-es-esemenytabla.md) · [Következő → 1. Szülő és eseménytábla](02-1-szulo-es-esemenytabla.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/SEMA/peldak/sema.md)
