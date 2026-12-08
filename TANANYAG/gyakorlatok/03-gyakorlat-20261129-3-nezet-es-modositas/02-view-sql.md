# 02_view.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (3) · Nézet és módosítás

A nézet eredménye változhat az alaptábla adatainak módosításakor. Módosítás előtt és után ugyanazzal a lekérdezéssel olvasd ki ugyanazt a kulcsot. [Kapcsolódó magyarázat](../../../TEMAK/LEKERDEZES/README.md)

## Mit keress a saját példányodban?

- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.
- **INSERT INTO**. Beszúrás előtt párosítsd az oszlopokat a VALUES rész értékeivel, és ellenőrizd a már létező szülőkulcsot.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A lekérdezés legyen újra használható nézetként.”

1. Előbb külön futtasd a nézetbe szánt SELECT-et. Nevezd el a számított kimeneti oszlopokat.
2. Készítsd el a nézetet, majd a nézet nevéből indított olvasással próbáld. A végeredmény megjelenítési sorrendjét a használó lekérdezésben add meg.
3. Ugyanabban a munkamenetben változtass egy próbaalapsort és olvasd vissza a normál nézetet. A várt változásnak látszania kell.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `CREATE TABLE` – a táblák definiálása.
- `INSERT INTO` – új sor felvétele.
- `COMMIT` – a tranzakció véglegesítése.

---

[← 01_dog_manager.sql · olvasási útmutató](01-dog-manager-sql.md) · [Következő → 03_dog_manager_update.sql · olvasási útmutató](03-dog-manager-update-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
