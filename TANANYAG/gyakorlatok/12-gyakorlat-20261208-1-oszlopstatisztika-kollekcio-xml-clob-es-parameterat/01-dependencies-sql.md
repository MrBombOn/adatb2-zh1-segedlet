# 01_dependencies.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261208 (1) · Oszlopstatisztika, kollekció, XML/CLOB és paraméterátadás

Oszloponként számolt COUNT(oszlop) kihagyja a NULL-t. A FIRST/NEXT és EXISTS törölt indexeknél is használható. CLOB-nál külön próba a hossz, részszöveg és keresési pozíció. IN OUT esetén figyeld meg a hívó változóját sikeres visszatérés után. [Kapcsolódó magyarázat](../../../TEMAK/FOGALMAK/behelyettesites.md#program)

## Mit keress a saját példányodban?

- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Miért invalid a rutin egy korábbi módosítás után?”

1. Az első fordítási hibát olvasd el a USER_ERRORS nézetben. Írd fel a program nevét és típusát is, mert a csomag fejlécének és törzsének neve egyezik.
2. A USER_DEPENDENCIES alapján ellenőrizd a hivatkozott típus vagy csomag állapotát. Előbbről indulj a függőségi láncon.
3. A javítás után az alapprogramot és a ráépülő rutint külön fordítsd, majd hívd meg egy ismert bemenettel.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `CREATE TABLE` – a táblák definiálása.

---

[← 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Következő → 02_dog_manager_col_stats.sql · olvasási útmutató](02-dog-manager-col-stats-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
