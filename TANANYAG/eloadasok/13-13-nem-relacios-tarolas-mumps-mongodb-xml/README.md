# 13. Nem relációs tárolás, MUMPS, MongoDB, XML

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Kitekintés a tárgyleírás szerint. Dokumentumban egy entitás változó felépítésű mezői együtt tárolhatók. XML esetén külön kérdés az XML-szerkezet előállítása, az elemek kiválasztása és a szöveg CLOB-ban kezelése. [Kapcsolódó magyarázat](../../../TEMAK/HALADO/attekintes.md#kitekintés)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Nagy szövegben keress, vagy csak egy részét jelenítsd meg.”

1. Döntsd el, hogy a kimenet hossz, kezdőpozíció vagy maga a részszöveg. Ezek három különböző típusú kérés.
2. A DBMS_LOB.SUBSTR argumentumainál a kért hossz megelőzi az 1-től induló pozíciót. CLOB-nál karakterekben gondolkozz.
3. Az ABCDEF mintából a negyedik karaktertől kért kettő DE. Próbálj a szöveg végénél induló olvasást is.

## XML-ből ismétlődő elemenként egy eredménysor kell

~~~sql
SELECT x.kod FROM XMLTABLE('/eg/jel'
  PASSING XMLTYPE('<eg><jel>A</jel><jel>B</jel></eg>')
  COLUMNS kod VARCHAR2(8) PATH '.') x ORDER BY x.kod;
~~~

Két sort várj, A és B értékkel. Az első útvonal az ismétlődő elemet választja ki, a pont annak aktuális értékét. MUMPS-nál hierarchikus kulcsútvonalat, MongoDB-nél dokumentumot és mezőutat keress; ezek kifejezéseit a saját környezetük értelmezi.

## Dokumentum és hierarchikus kulcs

Mindkét példa külön gyakorlókörnyezethez tartozik. MongoDB-ben a mongosh aktuális gyakorlóadatbázisában futtasd, a M-részletet pedig M parancssorban.

~~~javascript
db.eg_demo.updateOne({ kod: "A1" }, { $set: { sav: "V" } }, { upsert: true });
db.eg_demo.find({ kod: "A1" }, { _id: 0, sav: 1 });
~~~

A lekérdezés V sávot mutat. Az upsert ismételten ugyanazt a dokumentumot célozza, ha a kód azonos és egyetlen találata van.

~~~text
SET eg("A1","sav")="V"
WRITE eg("A1","sav"),!
~~~

Az M-változó két alsó indexe egy útvonalat ír le. A kimenet V. Ez helyi változó; a tartós globális változót a név előtti kalapjel különbözteti meg.

---

[← 12. Natív dinamikus SQL és DBMS_SQL](../12-12-nativ-dinamikus-sql-es-dbms-sql/README.md) · [Következő → Gyakorlati csomagok](../../gyakorlatok/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
