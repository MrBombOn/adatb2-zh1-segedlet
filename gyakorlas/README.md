# Önálló új gyakorló feladatsor

[Vissza](../README.md) | [init.sql](init.sql)

Egy fiktív kutatóállomás műszereit és méréseit használjuk. Az adatok mesterségesek, nem oktatói feladatokból származnak. A saját megoldásodat előbb önállóan írd meg, majd ellenőrizd a fejezet példáival. A pontok gyakorlási prioritások, nem hivatalos pontozás. Az init: 3 állomás, 4 műszer, 5 mérés; 3. állomásnak nincs műszere, 104-es műszernek nincs mérése.

| Saját gyakorló kérdés | Megoldás és magyarázat |
|---|---|
| Hozz létre külön kutatólab sémát, a meglévőt biztonságosan resetelve. | [01](../01-kornyezet.md) |
| Készíts táblákat: egyedi állomáskód, fix műszertípuskód, pozitív tartomány, kapcsolatok. | [02](../02-tablak.md) |
| A kalibrációs rekordok ID-ja 700-ról induljon; méréseket szúrj be egy utasítással, dinamikus dátummal. | [03](../03-dml.md) |
| Csak olyan műszerek tartományát növeld, amelyekhez már van mérés; archiváld a mérési sorokat ismétlés nélkül. | [03](../03-dml.md) |
| Minden állomás megjelenjen, a hiányzó műszer helyén szöveggel; listázd a sorozatszámokat elválasztva. | [04](../04-lekerdezes.md) |
| Készíts nézetet csoportonkénti összeggel és csökkenő sorszámmal. | [04](../04-lekerdezes.md) |
| Írj függvényt egy műszer tartományára; kezeld a nem létező és több találatos esetet. | [05](../05-plsql.md) |
| Szöveges kulcsú tömbben tárold egy állomás eszközeit, két OUT paraméterbe add a listát és minősítést. | [06](../06-kurzor.md) |
| Készíts műszerlelet objektumtípust és listát, paraméter nélküli és kétparaméteres konstruktorral. | [07](../07-tipusok.md) |
| Csomagban összesítsd a méréseket és kategorizáld azokat küszöbökkel; legyen privát inicializált változó. | [08](../08-package.md) |
| Egy műszert helyezz át másik állomásra, hibás bemenetnél ne változzon az adat; legyen napló és zárolás. | [09](../09-tranzakcio.md) |
| Keresd a műszereket megadott opcionális állapot és minimális tartomány alapján, bindokkal és objektumlistával. | [10](../10-dinamikus.md) |
| Hozz létre ütemezett ellenőrzést és változásnaplót, teszteld kézzel. | [11](../11-objektumok.md) |
| Keress meg egy rossz oszlopnevet és ellenőrizd a fordítási hibákat. | [12](../12-hibakereses.md) |
| Tárolj egy műszerleírást dokumentumként és XML-ként, kérdezd le. | [13](../13-kiegeszito.md) |

## Elvárt alapállapot
```sql
SELECT COUNT(*) FROM allomas; -- 3
SELECT COUNT(*) FROM muszer;  -- 4
SELECT COUNT(*) FROM meres;   -- 5
SELECT COUNT(*) FROM user_objects WHERE status='INVALID'; -- 0
```
Egyes fejezetek DDL-t és módosításokat végeznek; futtasd a visszaállító teszteket is, vagy tiszta sémareset után kezdd a következő fejezetet. Az ütemezett job példája commitol, ezért utolsóként teszteld.
