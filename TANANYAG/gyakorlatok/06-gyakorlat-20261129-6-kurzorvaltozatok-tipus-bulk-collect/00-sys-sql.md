# 00_sys.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT

A 04 jelű eljárás közvetlen FOR lekérdezéssel jár be, az 05 nevesített kurzoros FOR-ral, a 06 kézzel nyit és olvas. Hasonlítsd össze, ki zárja a kurzort. Az objektumlistás változatban a sor helyett példány kerül a gyűjteménybe. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/README.md)

## Mit keress a saját példányodban?

- **CREATE USER**. Az előkészítéshez ellenőrizd a kapcsolatot és a létrehozandó séma nevét.
- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.
- **INSERT INTO**. Beszúrás előtt párosítsd az oszlopokat a VALUES rész értékeivel, és ellenőrizd a már létező szülőkulcsot.
- **EXECUTE IMMEDIATE**. Írd fel a ténylegesen összeálló szöveg bind helyeit és a kimeneti változók sorrendjét.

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

[← Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT](README.md) · [Következő → 00_type_grant.sql · olvasási útmutató](00-type-grant-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
