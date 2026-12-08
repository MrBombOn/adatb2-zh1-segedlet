# 005_selects.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 · Alapmodell és beszúrás

Az admin- és a sémaszkriptek kapcsolatai eltérnek. Rajzold fel a kulcsokat, mielőtt feltöltöd a táblákat. A lekérdezés eredménysorait a beszúrt kapcsolatokból előre számold ki. [Kapcsolódó magyarázat](../../../TEMAK/TABLA/README.md)

## Mit keress a saját példányodban?

- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok is jelenjenek meg, akikhez semmi sem tartozik.”

1. A FROM oldalra kerüljön a megtartandó entitás. Az ON feltételben először csak a kulcskapcsolatot vizsgáld.
2. Adj hozzá egy szülőt gyermek nélkül. Döntsd el, hogy a gyermekre vonatkozó további szűrés az ON-ba vagy a WHERE-be való.
3. Összesítés előtt keresd meg ezt a sort. A gyermek kulcsa NULL legyen, így a COUNT(gyermek_kulcs) értéke később 0.

---

[← 004_dog_manager_insert_data.sql · olvasási útmutató](004-dog-manager-insert-data-sql.md) · [Következő → Gyakorlat-20261129 (1) · SELECT és induló DML/DDL](../02-gyakorlat-20261129-1-select-es-indulo-dml-ddl/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
