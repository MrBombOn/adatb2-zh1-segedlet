# 001_sys.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (1) · SELECT és induló DML/DDL

Olvasd szét az adatdefiníciót és az adatváltoztatást. UPDATE előtt azonos feltételű SELECT mutassa meg a célkulcsokat. DDL-t ne tegyél visszagörgetésre épülő DML-próba közepére. [Kapcsolódó magyarázat](../../../TEMAK/ADAT/PELDAK.md)

## Mit keress a saját példányodban?

- **CREATE USER**. Az előkészítéshez ellenőrizd a kapcsolatot és a létrehozandó séma nevét.
- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.
- **EXECUTE IMMEDIATE**. Írd fel a ténylegesen összeálló szöveg bind helyeit és a kimeneti változók sorrendjét.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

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

[← Gyakorlat-20261129 (1) · SELECT és induló DML/DDL](README.md) · [Következő → 002_dog_manager.sql · olvasási útmutató](002-dog-manager-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
