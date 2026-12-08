# 004_dml_ddl_indulo.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (1) · SELECT és induló DML/DDL

Olvasd szét az adatdefiníciót és az adatváltoztatást. UPDATE előtt azonos feltételű SELECT mutassa meg a célkulcsokat. DDL-t ne tegyél visszagörgetésre épülő DML-próba közepére. [Kapcsolódó magyarázat](../../../TEMAK/ADAT/PELDAK.md)

## Mit keress a saját példányodban?

- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.
- **INSERT INTO**. Beszúrás előtt párosítsd az oszlopokat a VALUES rész értékeivel, és ellenőrizd a már létező szülőkulcsot.
- **FOR UPDATE**. Külön kapcsolatból vizsgáld a zárolást, majd a tranzakció lezárása után ismételd meg a próbát.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik táblában tároljam ezt az adatot?”

1. Írj két külön eseményt ugyanahhoz az eszközhöz. Jelöld, mely tulajdonság marad közös és melyik változik eseményenként.
2. Rendelj oszloptípust a tárolt jelentéshez. A `0012` kód szövegként megtartja a vezető nullákat.
3. Rajzolj be egy második eseménysort. A két eseménynek külön azonosítója, de ugyanaz az eszközhivatkozása lehet.

**Hasonló művelet korábbi lapon:** [ZH1 / 2. Két összefüggő tábla](../../../GYAKORLAS/ZH/zh1/02-2-ket-osszefuggo-tabla.md) · [ZH1-POT / 1. Szülő és eseménytábla](../../../GYAKORLAS/ZH/zh1-pot/02-1-szulo-es-esemenytabla.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `INSERT INTO` – új sor felvétele.
- `CREATE TABLE` – a táblák definiálása.
- `FOR UPDATE` – a sor zárolása.
- `ROLLBACK` – a változások visszavonása.

---

[← 003_selects.sql · olvasási útmutató](003-selects-sql.md) · [Következő → Gyakorlat-20261129 (3) · Nézet és módosítás](../03-gyakorlat-20261129-3-nezet-es-modositas/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
