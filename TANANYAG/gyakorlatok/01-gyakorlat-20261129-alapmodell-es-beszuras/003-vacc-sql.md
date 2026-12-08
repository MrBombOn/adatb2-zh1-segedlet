# 003_vacc.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 · Alapmodell és beszúrás

Az admin- és a sémaszkriptek kapcsolatai eltérnek. Rajzold fel a kulcsokat, mielőtt feltöltöd a táblákat. A lekérdezés eredménysorait a beszúrt kapcsolatokból előre számold ki. [Kapcsolódó magyarázat](../../../TEMAK/TABLA/README.md)

## Mit keress a saját példányodban?

- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik táblában tároljam ezt az adatot?”

1. Írj két külön eseményt ugyanahhoz az eszközhöz. Jelöld, mely tulajdonság marad közös és melyik változik eseményenként.
2. Rendelj oszloptípust a tárolt jelentéshez. A `0012` kód szövegként megtartja a vezető nullákat.
3. Rajzolj be egy második eseménysort. A két eseménynek külön azonosítója, de ugyanaz az eszközhivatkozása lehet.

**Hasonló művelet korábbi lapon:** [ZH1 / 2. Két összefüggő tábla](../../../GYAKORLAS/ZH/zh1/02-2-ket-osszefuggo-tabla.md) · [ZH1-POT / 1. Szülő és eseménytábla](../../../GYAKORLAS/ZH/zh1-pot/02-1-szulo-es-esemenytabla.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `CREATE TABLE` – a táblák definiálása.

---

[← 002_dog_manager.sql · olvasási útmutató](002-dog-manager-sql.md) · [Következő → 004_dog_manager_insert_data.sql · olvasási útmutató](004-dog-manager-insert-data-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
