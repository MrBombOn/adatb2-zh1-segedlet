# 0. Ismételhető séma-előkészítés

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Gondold végig mindkét induló állapotot. Ha létezik a kijelölt tesztséma, az előkészítés más útvonalat igényel, mint amikor hiányzik. Csak az elvárt hiányhibát kezeld.

**Szintaktikai kapaszkodó**

```sql
PRAGMA EXCEPTION_INIT(<kivetel>, -1918);
```

Csak külön kért törlésnél, eldobható gyakorlósémában használd. Admin kapcsolatban ellenőrizd a célnevet. A hiányzó felhasználó hibáját nevesített kivételhez lehet kötni. Egyéb hiba állítsa meg a folyamatot. A DROP USER ... CASCADE a séma objektumait is törli.

**Önellenőrzés.** A második teljes előkészítés is ugyanabba a tiszta induló állapotba vezessen.

[Részletesen: Ismételhető előkészítés](../../SEMA/README.md#lepes-5) · [Értelmezési példa: „Ha már létezik” vagy „bármennyiszer futtatható”](../../SEMA/PELDAK.md#pelda-3)
