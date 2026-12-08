# Feladatmondatból művelet

[Vissza a kezdőlapra](README.md)

1. Karikázd be a kért műveletet és a kimenetet. A „listázd” általában `SELECT`, az „írd ki a konzolra” `DBMS_OUTPUT`, az „add vissza” függvénynél `RETURN`, eljárásnál kijelölt `OUT` paraméter.
2. Írd mellé a forrást és az azonosság kulcsát. Módosítás előtt ugyanazzal a feltétellel listázd ki az érintett sorokat.
3. Döntsd el, mi legyen egy eredménysor: forrássor, szülő, csoport vagy objektum. A mintát ehhez válaszd.
4. Az olyan módosítók, mint „utólag”, „egyetlen utasítással”, „adott kezdőértéktől”, „akkor is”, „csak ha még nincs”, külön ellenőrzési feltételek.

## Mondatok és szintaxis

- „Kötelező”, „egyedi”, „pozitív”, „létező szülőre mutasson”, „utólag add hozzá” → `NOT NULL`, `UNIQUE`, `CHECK`, `FOREIGN KEY`, `ALTER TABLE`. [Táblák és megszorítások](SQL.md#táblák-és-megszorítások)
- „Feltöltés egyetlen utasítással”, „szerkezet adatok nélkül”, „futtatható többször”, „dátum alapján szétválogatva” → `INSERT ALL`, üres CTAS, beszúró ágú `MERGE`, feltételes többtáblás beszúrás. [Adatmódosítás](SQL.md#adatmódosítás)
- „Akkor is, ha nincs pár”, „nulla darab” → `LEFT JOIN`, a jobb oldali azonosító `COUNT`-ja. „Legalább ennyi egy csoportban” → `HAVING`. „Összefűzve, rendezve” → `LISTAGG`. [Lekérdezés](SQL.md#lekérdezés)
- „Csoportonkénti összeg minden sor mellett”, „sorszám kategóriánként” → `OVER (PARTITION BY ...)` és `ROW_NUMBER`. „Legelső/legutolsó” → teljes rendezés és utána Top-N. [Lekérdezés](SQL.md#lekérdezés)
- „Nincs adat vagy túl sok”, „egy adott azonosító” → `SELECT INTO` és külön kivételág. Ha csak darabszám kell, a csoportosítás nélküli `COUNT(*)` 0-t ad üres találatra. [Szubrutinok](PLSQL.md#függvény-eljárás-kivétel)
- „Tárolj több attribútumot”, „alapértéket adó konstruktor”, „objektumok listája” → objektum, saját konstruktor, SQL nested table. „Kulcs szerint járd be” → asszociatív tömb, `FIRST/NEXT`. [Típusok](PLSQL.md#objektumok-és-kollekciók)
- „Oracle nyissa és zárja a megnevezett kurzort” → explicit kurzor `FOR` ciklusban. „Privát változó, az első használatkor” → package body és inicializáló blokk. [Kurzor és csomag](PLSQL.md#kurzor-és-csomag)
- „Beszúráskor automatikus azonosító” → `SEQUENCE` és sortrigger. „Ne módosíthassa párhuzamosan” → `SELECT ... FOR UPDATE`. „Saját hibakód” → `RAISE_APPLICATION_ERROR` és szükség szerint `EXCEPTION_INIT`. [Triggerek és zárolás](HALADO.md#triggerek-és-zárolás)
- „Futáskor összeálló lekérdezés”, „értékek paraméterként” → bind és `OPEN ... FOR ... USING`, változó szerkezetnél `DBMS_SQL`. „Ütemezve és kézzel is indítható” → `DBMS_SCHEDULER`. [Dinamikus SQL](HALADO.md#dinamikus-sql) · [Ütemezés](HALADO.md#ütemezés)
