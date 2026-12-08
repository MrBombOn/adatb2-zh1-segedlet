# 09_dbms_output.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (5) · Eljárás, előzmény, csomag és output

Kövesd végig a módosított kulcsot az eredeti és a történeti táblában. A tesztfájlban különítsd el a hívás paramétereit és a megfigyelt kimenetet. [Kapcsolódó magyarázat](../../../TEMAK/PROGRAM/README.md)

## Mit keress a saját példányodban?

- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Adja vissza az értéket, vagy írja ki?”

1. A függvény deklarált visszatérési típusát, az eljárás OUT paraméterét és a konzolos üzenetet jelöld három külön kimenetként.
2. OUT paraméterhez írható hívói változót adj. Kiírásnál nyisd meg a megfelelő kapcsolat outputját.
3. A hívás után olvasd vissza az eredményt onnan, ahová a feladat kéri. A megjelent üzenet önmagában nem igazolja, hogy az OUT érték beállt.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.

---

[← 08_all_dog_details.prc · olvasási útmutató](08-all-dog-details-prc.md) · [Következő → Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT](../06-gyakorlat-20261129-6-kurzorvaltozatok-tipus-bulk-collect/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
