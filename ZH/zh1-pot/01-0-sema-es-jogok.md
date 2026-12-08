# 0. Séma és jogok

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Nézd meg, létezik-e a megadott gyakorlóséma, és melyik kapcsolattal végezhető az előkészítés. A saját objektumokat az új kapcsolatban hozd létre.

**Szintaktikai kapaszkodó**

```sql
PRAGMA EXCEPTION_INIT(<kivetel>, -1918);
```

Csak külön kért törlésnél, eldobható gyakorlósémában használd. Admin kapcsolatban ellenőrizd a célnevet. A hiányzó felhasználó hibáját nevesített kivételhez lehet kötni. Egyéb hiba állítsa meg a folyamatot. A DROP USER ... CASCADE a séma objektumait is törli.

**Önellenőrzés.** Olvasd vissza a felhasználó nevét.

[Részletesen: Ismételhető előkészítés](../../SEMA/README.md#lepes-5) · [Értelmezési példa: „Ha már létezik” vagy „bármennyiszer futtatható”](../../SEMA/PELDAK.md#pelda-3)
