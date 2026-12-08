# „Ha már létezik” vagy „bármennyiszer futtatható”

[Vissza a START döntési pontjához](../../../START/01-sema.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Írd fel, mi ismétlődhet: a teljes tesztséma előkészítése vagy csak egy tábla adatainak feltöltése. A kettő mást jelent. Az előkészítéshez nézd meg a célnevet és a létező objektumokat. Ismételhető feltöltésnél a meglevő adat megőrzése lehet követelmény.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/sema.md)

```sql
WHERE username = UPPER('<nev>')
```

**A kódrészlet olvasása.** Ez szűrőrészlet a felhasználókat felsoroló szótárnézethez. Az idézőjel a keresett szövegértéket határolja. A CREATE USER utáni név ezzel szemben objektumazonosító.

**Próbáld ki.** Ismételhető feltöltés próbájánál jelölj meg egy régi sort. A második betöltés után is keresd meg ugyanazzal a kulccsal.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Futtatható legyen akkor is, ha már létezik.”

1. Azonosítsd az ismételhető művelet határát. Az egyszeri séma-előkészítést és a többszöri adatbetöltést válaszd szét.
2. Feljegyzésben kövesd végig a hiányzó és a létező objektum ágát. Csak az előírt hiányhibát kezeld.
3. Újrafuttatáskor az elvárt végállapotot vizsgáld. Megőrzendő adatoknál a régi sor kulcsát és mezőit is ellenőrizd.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 0. Séma és jogok](../../../GYAKORLAS/ZH/zh1-pot/01-0-sema-es-jogok.md) · [ZH1-POTPOT / 0. Ismételhető séma-előkészítés](../../../GYAKORLAS/ZH/zh1-potpot/01-0-ismetelheto-sema-elokeszites.md).

---

[← „Add meg a megfelelő jogokat”](02-add-meg-a-megfelelo-jogokat.md) · [Következő → Séma és jogosultság · feladatmondatok példákkal](../PELDAK.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/sema.md)
