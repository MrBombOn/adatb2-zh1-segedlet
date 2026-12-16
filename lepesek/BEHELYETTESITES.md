# Mi a fix SQL, és mi az, amit a feladatból kell kiolvasnom?

[Vissza a lépésekhez](README.md) · [Feladatszöveg-kereső](../README.md)

A piros diff-blokk jelmagyarázat, **nem SQL**. A GitHub kódkiemelése és színe a felülettől függhet. A példában szereplő név helyett a feladat szövegében megadott pontos nevet írd. Ha nincs megadva, válassz beszédes nevet és használd következetesen.

## Példa: „Hozz létre egy CSILLAGLAB nevű sémát, a jelszava legyen Minta123, ha létezik, előbb töröld.”

Általános szerkezet:
```sql
CREATE USER SEMA_NEV IDENTIFIED BY "JELSZO"
DEFAULT TABLESPACE users QUOTA UNLIMITED ON users;
```

```diff
- SEMA_NEV → CSILLAGLAB
- JELSZO → Minta123
```
- SEMA_NEV: a „nevű sémát” előtti megadott név. Ugyanez a DROP és a GRANT utasításokban.
- JELSZO: a „jelszava legyen” után található érték. Az idézőjel a szintaxis része.
- Ha „előbb töröld” → a feltételes törlés a CREATE elé kerül. Ha nem kérik a törlést, ne törölj adatot. [Séma opciók](01.md).

Önálló, fiktív példa a behelyettesítés után:
```sql
CREATE USER CSILLAGLAB IDENTIFIED BY "Minta123"
DEFAULT TABLESPACE users QUOTA UNLIMITED ON users;
```
Ez csak a létrehozás lépése; a feltételes reset és jogok a [01. útmutatóban](01.md) külön találhatók.

## Mit keresek a feladatban?

| Ha a szöveg ezt mondja | Melyik rész változik? | Opciók és lépések |
|---|---|---|
| „X nevű táblát / nézetet / függvényt” | objektumnév = X | [02](02.md), [04](04.md), [05](05.md) |
| „A mellékelt INSERT alapján” | INSERT INTO utáni név és zárójeles oszloplista; az adattípus a követelményből | [02](02.md) |
| „Kötelező / opcionális / egyedi” | NOT NULL / nincs NOT NULL / UNIQUE | [02](02.md) |
| „Fixen N karakter / N számjegy, M tizedes” | CHAR(N) / NUMBER(N,M) | [02](02.md) |
| „N-ről induljon, M-esével” | START WITH N, INCREMENT BY M | [03](03.md) |
| „N%-kal emeld / csökkentsd” | szorzó 1+N/100 vagy 1-N/100 | [03](03.md) |
| „Régebbi / frissebb N hónapnál” | ADD_MONTHS(TRUNC(SYSDATE),-N), < vagy >= | [03](03.md) |
| „Legalább / legfeljebb / több mint / kevesebb mint” | >= / <= / > / < | [04](04.md) |
| „Akkor is, ha nincs” | LEFT JOIN, jobb oldali PK számolása | [04](04.md) |
| „X-szel elválasztva, Y szerint rendezve” | LISTAGG elválasztója és WITHIN GROUP ORDER BY oszlopa | [04](04.md) |
| „Csoportonként” | GROUP BY vagy PARTITION BY; attól függ, összevonandók-e a sorok | [04](04.md) |
| „Nincs találatnál X-et adjon vissza” | RETURN X, OUT értékadás vagy DBMS_OUTPUT a kért kimenet szerint | [05](05.md) |
| „N bemeneti, M kimeneti paraméter” | paraméternevek, IN/OUT, típus, sorrend | [05](05.md) |
| „Szöveges indexű tömb, az ID legyen a kulcs” | INDEX BY VARCHAR2 és TO_CHAR(ID_OSZLOP) | [06](06.md) |
| „Konstruktor N paraméterrel, alapérték X” | paraméterlista, SELF mezők, X értéke | [07](07.md) |
| „Globális, de kívülről nem elérhető” | PACKAGE BODY változó, inicializáló blokk | [08](08.md) |
| „Zárold a táblát / rekordot” | LOCK TABLE / FOR UPDATE, célobjektum | [09](09.md) |
| „Opcionális szűrők, bind változók” | paraméterek, WHERE feltételek, USING sorrendje | [10](10.md) |
| „Naponta / N percenként” | FREQ=DAILY / FREQ=MINUTELY;INTERVAL=N | [11](11.md) |

## Mi nem behelyettesítendő?

SQL kulcsszavak (CREATE, SELECT, FROM, WHERE, BEGIN, END, GRANT) a szintaxis részei. A DUAL Oracle segédtábla, a USER_ERRORS hibakereső nézet. A WHERE 1=0 mindig hamis, a WHERE 1=1 mindig igaz kiindulási feltétel; ezek szerkezeti elemek. A SELECT INTO változóneve lehet saját választás, de az előírt program- és paraméterneveket ne nevezd át. A tesztazonosítót mindig létező tesztadatból válaszd, a nem létező esethez ellenőrzött hiányzó értéket használj.

A fiktív példák a tanulást szolgálják. Vizsgán a saját megoldás írása és az oktatói szabályok érvényesek.
