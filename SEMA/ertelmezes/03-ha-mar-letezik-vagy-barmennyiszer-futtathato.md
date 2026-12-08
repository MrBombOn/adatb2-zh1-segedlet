# „Ha már létezik” vagy „bármennyiszer futtatható”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Írd fel, mi ismétlődhet: a teljes tesztséma előkészítése vagy csak egy tábla adatainak feltöltése. A kettő mást jelent. Az előkészítéshez nézd meg a célnevet és a létező objektumokat. Ismételhető feltöltésnél a meglevő adat megőrzése lehet követelmény.

```sql
WHERE username = UPPER('<nev>')
```

**A kódrészlet olvasása.** Ez szűrőrészlet a felhasználókat felsoroló szótárnézethez. Az idézőjel a keresett szövegértéket határolja. A CREATE USER utáni név ezzel szemben objektumazonosító.

**Próbáld ki.** Ismételhető feltöltés próbájánál jelölj meg egy régi sort. A második betöltés után is keresd meg ugyanazzal a kulccsal.
