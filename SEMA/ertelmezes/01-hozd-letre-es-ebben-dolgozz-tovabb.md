# „Hozd létre, és ebben dolgozz tovább”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

A mondat két műveletet kér. Az első a felhasználó létrehozása a szükséges jogú kapcsolatból. A második egy új bejelentkezés a megadott adatbázishoz. Egy már nyitott SQL Window továbbra is a saját kapcsolatát használja.

```sql
SELECT USER FROM dual
```

**A kódrészlet olvasása.** A USER a bejelentkezett felhasználó neve. A dual egyetlen sort ad, ezért az eredmény könnyen leolvasható. Ha MUHELY a gyakorlatban választott név, akkor ezt várd az új ablakban.

**Próbáld ki.** Az adminablakban sikerül a létrehozás, de az új táblát még ugyanott hozod létre. Az új kapcsolat USER_TABLES listájából ezért hiányzik a tábla.
