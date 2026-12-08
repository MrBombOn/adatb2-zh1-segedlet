# 00_sys.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261208 · A dátumos listázás decemberi csomagja

Ugyanezt a feladattípust ellenőrizd nulla találattal is. A lista típusát és a benne tárolt objektum alakját a fordítás előtt kell létrehozni. Függőséget a USER_DEPENDENCIES nézetben vizsgálhatsz. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/PELDAK.md)

## Mit keress a saját példányodban?

- **CREATE USER**. Az előkészítéshez ellenőrizd a kapcsolatot és a létrehozandó séma nevét.
- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.
- **INSERT INTO**. Beszúrás előtt párosítsd az oszlopokat a VALUES rész értékeivel, és ellenőrizd a már létező szülőkulcsot.
- **BULK COLLECT**. Vesd össze a SELECT egy sorának típusát a gyűjtemény elemtípusával. Próbálj üres eredményt is.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik kapcsolatból induljon a kiadott script?”

1. A saját példány elejétől keresd ki a kapcsolatváltásokat, a létrehozandó objektumokat és a szükséges jogokat.
2. Jelöld meg, hol ér véget az előkészítés és hol kezdődik a vizsgált új művelet. A teljes szkript indítása előtt nézd meg, mit változtatna a már meglévő adatokon.
3. Az előkészítés után USER és USER_OBJECTS alapján ellenőrizd a sémát és egy elvárt objektumot. Ezután a témához tartozó kisebb fájllal folytasd.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `EXECUTE IMMEDIATE` – a futáskor összeállított utasítás végrehajtása.
- `CREATE USER` – a felhasználó létrehozása.
- `GRANT` – jogok kiosztása.
- `CREATE TABLE` – a táblák definiálása.

---

[← Gyakorlat-20261208 · A dátumos listázás decemberi csomagja](README.md) · [Következő → 01_list_dogs_by_birth_date.fnc · olvasási útmutató](01-list-dogs-by-birth-date-fnc.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
