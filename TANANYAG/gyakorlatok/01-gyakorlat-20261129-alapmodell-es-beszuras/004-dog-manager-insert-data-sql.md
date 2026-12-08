# 004_dog_manager_insert_data.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 · Alapmodell és beszúrás

Az admin- és a sémaszkriptek kapcsolatai eltérnek. Rajzold fel a kulcsokat, mielőtt feltöltöd a táblákat. A lekérdezés eredménysorait a beszúrt kapcsolatokból előre számold ki. [Kapcsolódó magyarázat](../../../TEMAK/TABLA/README.md)

## Mit keress a saját példányodban?

- **INSERT INTO**. Beszúrás előtt párosítsd az oszlopokat a VALUES rész értékeivel, és ellenőrizd a már létező szülőkulcsot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Több rekord egy utasításban.”

1. Rajzolj egy sort minden tervezett INTO ághoz. Balra írd az oszloplistát, jobbra az értékeket ugyanabban a sorrendben.
2. A referált kulcsok már létezzenek, vagy az egyetlen utasítás után álljon elő konzisztens kapcsolatrendszer.
3. Próbáld két új sorral. Ha a forráslekérdezés két sort ad, minden feltétel nélküli ág mindkét forrássorra lefut.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `INSERT INTO` – új sor felvétele.
- `COMMIT` – a tranzakció véglegesítése.

---

[← 003_vacc.sql · olvasási útmutató](003-vacc-sql.md) · [Következő → 005_selects.sql · olvasási útmutató](005-selects-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
