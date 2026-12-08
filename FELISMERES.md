# Feladatmondatból művelet

[Elfogadható nevek, értékek, feltételek és paraméterek](BEHELYETTESITES.md)

[Vissza a kezdőlapra](README.md)

1. Karikázd be a kért műveletet és a kimenetet. A „listázd” általában `SELECT`, az „írd ki a konzolra” `DBMS_OUTPUT`, az „add vissza” függvénynél `RETURN`, eljárásnál kijelölt `OUT` paraméter.
2. Írd mellé a forrást és az azonosság kulcsát. Módosítás előtt ugyanazzal a feltétellel listázd ki az érintett sorokat.
3. Döntsd el, mi legyen egy eredménysor: forrássor, szülő, csoport vagy objektum. A mintát ehhez válaszd.
4. Az olyan módosítók, mint „utólag”, „egyetlen utasítással”, „adott kezdőértéktől”, „akkor is”, „csak ha még nincs”, külön ellenőrzési feltételek.

## Keresés a feladat szavai alapján

Kattints arra a fordulatra, amelyik a saját feladatodban is szerepel. A példában először a kért eredményt keresd meg, majd a rövid kódrészlet alatt nézd meg, hogyan hat a választás a próbaadatokra.

### Séma és jogosultság

- [„Hozd létre, és ebben dolgozz tovább”](SEMA/PELDAK.md#pelda-1)
- [„Add meg a megfelelő jogokat”](SEMA/PELDAK.md#pelda-2)
- [„Ha már létezik” vagy „bármennyiszer futtatható”](SEMA/PELDAK.md#pelda-3)

### Táblatervezés

- [„Tároljuk” és „egy elemhez több esemény tartozhat”](TABLA/PELDAK.md#pelda-1)
- [„Kötelező”, „egyedi”, „pozitív”](TABLA/PELDAK.md#pelda-2)
- [„Összesen hat számjegy, három tizedes”](TABLA/PELDAK.md#pelda-3)

### Adatmódosítás és dátumok

- [„Egyszerre több sort” és „ha már megvan”](ADAT/PELDAK.md#pelda-1)
- [„Félévnél régebbi” és „a mai nap”](ADAT/PELDAK.md#pelda-2)
- [„Növeld valamennyivel” és „legyen az új érték”](ADAT/PELDAK.md#pelda-3)

### Lekérdezések értelmezése

- [„Minden szülő, akkor is, ha nulla”](LEKERDEZES/PELDAK.md#pelda-1)
- [„Csoportonként” és „minden sor mellett”](LEKERDEZES/PELDAK.md#pelda-2)
- [„Legalább”, „kevesebb mint”, „csak azok a csoportok”](LEKERDEZES/PELDAK.md#pelda-3)
- [„A legutolsóhoz tartozó összes adat”](LEKERDEZES/PELDAK.md#pelda-4)

### PL/SQL vezérlés és kimenet

- [„Adja vissza”, „adja át” és „írja ki”](PROGRAM/PELDAK.md#pelda-1)
- [„Nincs találat” és „nincs kapcsolt sora”](PROGRAM/PELDAK.md#pelda-2)
- [„A kurzor kezelését az Oracle végezze”](PROGRAM/PELDAK.md#pelda-3)
- [„Privát”, „csomagszintű”, „inicializáláskor”](PROGRAM/PELDAK.md#pelda-4)

### Objektumok és listák

- [„Csak két paramétert várjon”](TIPUS/PELDAK.md#pelda-1)
- [„Listát adjon vissza” és „pontosan egy jelzőelem”](TIPUS/PELDAK.md#pelda-2)
- [„Szövegként használt kulccsal járd be”](TIPUS/PELDAK.md#pelda-3)

### Összetett műveletek

- [„A betöltő szkript érintetlenül futtatható legyen”](HALADO/PELDAK.md#pelda-1)
- [„Más tranzakció ne módosíthassa” és „dobd tovább”](HALADO/PELDAK.md#pelda-2)
- [„Paraméterezve, futás közben”](HALADO/PELDAK.md#pelda-3)
- [„Ütemezve” és „kézzel is indítható”](HALADO/PELDAK.md#pelda-4)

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

## Alkalmazás gyakorlás közben

Az „egy sor minden csoporthoz” mondatban a csoport a kimenet egysége. A „minden sor mellett” mondatban az eredeti tétel az egység. Ha ugyanezt az 5 és 7 értékkel próbálod, az elsőnél egy 12-es összeget, a másodiknál két tétel mellett külön-külön 12-t várj.

---

[← Adatbázisok 2 · Oracle 11g](README.md) · [Következő → Oracle 11g példatár · csillagászati megfigyelések](PELDATAR/README.md) · [Elakadtam](HIBAKERESO.md)
