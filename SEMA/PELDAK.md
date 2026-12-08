# Séma és jogosultság · feladatmondatok példákkal

[Szintaxis és lépések](README.md) · [Minden témakör](../FELISMERES.md)

- [„Hozd létre, és ebben dolgozz tovább”](#pelda-1)
- [„Add meg a megfelelő jogokat”](#pelda-2)
- [„Ha már létezik” vagy „bármennyiszer futtatható”](#pelda-3)

<a id="pelda-1"></a>

## „Hozd létre, és ebben dolgozz tovább”

A mondat két műveletet kér. Az első a felhasználó létrehozása a szükséges jogú kapcsolatból. A második egy új bejelentkezés a megadott adatbázishoz. Egy már nyitott SQL Window továbbra is a saját kapcsolatát használja.

```sql
SELECT USER FROM dual
```

**A kódrészlet olvasása.** A USER a bejelentkezett felhasználó neve. A dual egyetlen sort ad, ezért az eredmény könnyen leolvasható. Ha MUHELY a gyakorlatban választott név, akkor ezt várd az új ablakban.

**Próbáld ki.** Az adminablakban sikerül a létrehozás, de az új táblát még ugyanott hozod létre. Az új kapcsolat USER_TABLES listájából ezért hiányzik a tábla.

<a id="pelda-2"></a>

## „Add meg a megfelelő jogokat”

Olvasd végig a későbbi feladatokat is. A belépés, táblalétrehozás és nézetlétrehozás három külön képesség. A tárhelykorlát szintén külön kérdés.

```sql
GRANT <rendszerjog> TO <felhasznalo>
```

**A kódrészlet olvasása.** A TO után a kedvezményezett neve áll. Ha a következő lépés nézet létrehozása saját táblák felett, a keresett jog CREATE VIEW. Táblához CREATE TABLE és a kijelölt táblatéren megfelelő kvóta kell.

**Próbáld ki.** Sikeres bejelentkezés után is kaphatsz tárhelyhibát az első beszúrásnál. ORA-01950 esetén az üzenetben szereplő táblateret és a felhasználó kvótáját vizsgáld.

<a id="pelda-3"></a>

## „Ha már létezik” vagy „bármennyiszer futtatható”

Írd fel, mi ismétlődhet: a teljes tesztséma előkészítése vagy csak egy tábla adatainak feltöltése. A kettő mást jelent. Az előkészítéshez nézd meg a célnevet és a létező objektumokat. Ismételhető feltöltésnél a meglevő adat megőrzése lehet követelmény.

```sql
WHERE username = UPPER('<nev>')
```

**A kódrészlet olvasása.** Ez szűrőrészlet a felhasználókat felsoroló szótárnézethez. Az idézőjel a keresett szövegértéket határolja. A CREATE USER utáni név ezzel szemben objektumazonosító.

**Próbáld ki.** Ismételhető feltöltés próbájánál jelölj meg egy régi sort. A második betöltés után is keresd meg ugyanazzal a kulccsal.
