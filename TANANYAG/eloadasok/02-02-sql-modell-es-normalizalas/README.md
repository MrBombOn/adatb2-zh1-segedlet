# 02. SQL, modell és normalizálás

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Ha egy sorba több ismétlődő értéket írnál, vizsgáld meg a külön gyerektáblát. A lekérdezésnél előbb az egy eredménysor jelentését mondd ki, majd válassz szűrést, kapcsolást és csoportosítást. [Kapcsolódó magyarázat](../../../TEMAK/LEKERDEZES/PELDAK.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik adat ismétlődhet egy másik adat mellett?”

1. Válassz egy valós példányt és írj hozzá két külön eseményt. Írd le, melyik mező tartozik a példányhoz és melyik az eseményhez.
2. Jelölj ki kulcsot mindkét entitásban, és mondd ki a kapcsolat irányát.
3. Ha egy névváltoztatás több régi eseménysor átírását igényelné, vizsgáld felül, hol tároltad a törzsadatot.

## Egy vagy több rekord írja le ugyanazt a dolgot?

~~~sql
WITH naplo (muszer, hely) AS (
  SELECT 'M1','Kelet' FROM dual UNION ALL SELECT 'M1','Nyugat' FROM dual
)
SELECT muszer, COUNT(DISTINCT hely) AS helyek FROM naplo
GROUP BY muszer HAVING COUNT(DISTINCT hely) > 1;
~~~

M1 és 2 az eredmény. Ha egy műszernek az adott időben csak egy helye lehet, az ismételt szöveg ellentmondást rejt. Külön műszertörzsben egy kulcshoz egy helyet tárolj. Ha a hely időben változik, az időpont is része a modellnek.

---

[← 01. Reláció, tárolás és séma](../01-01-relacio-tarolas-es-sema/README.md) · [Következő → 03. DML, DDL, tranzakció és jog](../03-03-dml-ddl-tranzakcio-es-jog/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
