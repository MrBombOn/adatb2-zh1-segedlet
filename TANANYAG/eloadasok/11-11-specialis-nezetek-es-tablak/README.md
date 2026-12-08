# 11. Speciális nézetek és táblák

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Nézet definíciót tárol, materializált nézet eredményadatot is. Ideiglenes táblánál az ON COMMIT opció dönt az adat élettartamáról. Külső táblához a DIRECTORY szerveroldali helyre mutat. [Kapcsolódó magyarázat](../../../TEMAK/HALADO/attekintes.md#kitekintés)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A köztes sorok csak a feldolgozás alatt éljenek.”

1. Válassz munkamenethez vagy tranzakcióhoz kötött élettartamot a feladat elvárt viselkedése alapján.
2. Ugyanabban a kapcsolatban commit előtt és után is számold meg a saját sorokat.
3. Új kapcsolatban is ellenőrizd a táblát. A definíció közös, az ideiglenes sorok a saját munkamenethez tartoznak.

## Meddig él a köztes eredmény?

~~~sql
CREATE GLOBAL TEMPORARY TABLE eg_atmenet (n NUMBER) ON COMMIT DELETE ROWS;
INSERT INTO eg_atmenet VALUES (7);
SELECT COUNT(*) FROM eg_atmenet;
COMMIT;
SELECT COUNT(*) FROM eg_atmenet;
~~~

Kikapcsolt automatikus véglegesítéssel 1, majd 0 az eredmény. A táblaleírás megmarad. ON COMMIT PRESERVE ROWS esetén a saját munkameneted sorai commit után is elérhetők.

## Materializált nézet frissítése

Külön gyakorlósémában CREATE MATERIALIZED VIEW és CREATE TABLE jog, illetve kvóta szükséges. A közönséges nézethez viszonyítva itt a frissítés idejét is megfigyelheted.

~~~sql
CREATE TABLE eg_forras (n NUMBER);
INSERT INTO eg_forras VALUES (3);
COMMIT;
CREATE MATERIALIZED VIEW eg_osszes_mv REFRESH COMPLETE ON DEMAND AS
SELECT COUNT(*) AS db FROM eg_forras;
INSERT INTO eg_forras VALUES (7);
COMMIT;
SELECT db FROM eg_osszes_mv;
BEGIN
  DBMS_MVIEW.REFRESH('EG_OSSZES_MV','C');
END;
/
SELECT db FROM eg_osszes_mv;
~~~

Frissítés előtt 1, utána 2 a darabszám. Külső táblához más előfeltétel kell: szerveroldali DIRECTORY, olvasási jog és a megadott formátumú fájl.

---

[← 10. Kivételek és jobok](../10-10-kivetelek-es-jobok/README.md) · [Következő → 12. Natív dinamikus SQL és DBMS_SQL](../12-12-nativ-dinamikus-sql-es-dbms-sql/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/LEKERDEZES/peldak/nezet.md)
