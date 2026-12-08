# Gyakorlat-20261129 · Alapmodell és beszúrás

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Az admin- és a sémaszkriptek kapcsolatai eltérnek. Rajzold fel a kulcsokat, mielőtt feltöltöd a táblákat. A lekérdezés eredménysorait a beszúrt kapcsolatokból előre számold ki. [Kapcsolódó magyarázat](../../../TEMAK/TABLA/README.md)

- [001_sys.sql](001-sys-sql.md)
- [002_dog_manager.sql](002-dog-manager-sql.md)
- [003_vacc.sql](003-vacc-sql.md)
- [004_dog_manager_insert_data.sql](004-dog-manager-insert-data-sql.md)
- [005_selects.sql](005-selects-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik adat ismétlődhet egy másik adat mellett?”

1. Válassz egy valós példányt és írj hozzá két külön eseményt. Írd le, melyik mező tartozik a példányhoz és melyik az eseményhez.
2. Jelölj ki kulcsot mindkét entitásban, és mondd ki a kapcsolat irányát.
3. Ha egy névváltoztatás több régi eseménysor átírását igényelné, vizsgáld felül, hol tároltad a törzsadatot.

## Mi van, ha két céltáblát kell feltölteni?

~~~sql
CREATE TABLE eg_rovid (n NUMBER);
CREATE TABLE eg_hosszu (n NUMBER);
INSERT FIRST
  WHEN n < 3 THEN INTO eg_rovid (n) VALUES (n)
  ELSE INTO eg_hosszu (n) VALUES (n)
SELECT LEVEL AS n FROM dual CONNECT BY LEVEL <= 4;
SELECT n FROM eg_rovid ORDER BY n;
SELECT n FROM eg_hosszu ORDER BY n;
~~~

Az első táblában 1 és 2, a másodikban 3 és 4 jelenik meg. Az INSERT FIRST forrássoronként az első megfelelő ágat választja. INSERT ALL esetén több feltételes ág is teljesülhet.

---

[← Gyakorlati csomagok](../README.md) · [Következő → 001_sys.sql · olvasási útmutató](001-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
