# Ismert feladatsorok – tételes lefedettségi térkép

[Vissza a feladatszöveg-keresőbe](README.md)

A forrásokból a feladattípusokat azonosítottuk. Az alábbi rövid, általános megfogalmazások nem az eredeti feladatok teljes szövegei. A példák új kutatólabos adatmodellen futnak.

| Forrás / feladat | Általános követelmény | Fejezet |
|---|---|---|
| ZH1 1 | Séma, jelszó, jogok | [01](01-kornyezet.md) |
| ZH1 2–3 | Két tábla, kötelező mezők, PK/FK/UNIQUE/CHECK | [02](02-tablak.md) |
| ZH1 4 | Többtáblás INSERT ALL, kapcsolatok | [00](00-kombinaciok.md), [03](03-dml.md) |
| ZH1 5 | Üres CTAS, ismételhető MERGE | [03](03-dml.md) |
| ZH1 6 | Két üres CTAS, dátum szerinti szétválogatás | [03](03-dml.md) |
| ZH1 7 | VIEW, GROUP BY, COUNT, LISTAGG, legalább egy kapcsolat | [04](04-lekerdezes.md) |
| ZH1 8 | LIKE, ABC szerint legutolsó, minden kapcsolódó rekord, LEFT JOIN | [04](04-lekerdezes.md) |
| ZH1 pót 0–2 | Sémareset, típusok és megszorítások | [01](01-kornyezet.md), [02](02-tablak.md) |
| ZH1 pót 3 | INSERT ALL, mai és későbbi dátum | [00](00-kombinaciok.md), [03](03-dml.md) |
| ZH1 pót 4 | Feltételes százalékos UPDATE, EXISTS | [03](03-dml.md) |
| ZH1 pót 5 | Soronkénti csoportösszeg, csoporton belüli sorszám | [04](04-lekerdezes.md) |
| ZH1 pót 6 | LEFT JOIN, COUNT, UPPER LIKE, HAVING | [00](00-kombinaciok.md), [04](04-lekerdezes.md) |
| ZH1 pótpót 0–2 | Újrafuttatható séma, CHAR(1), NUMBER(p,s), utólagos constraint | [01](01-kornyezet.md), [02](02-tablak.md) |
| ZH1 pótpót 3 | Többtáblás feltöltés, üres kapcsolat, relatív dátum | [00](00-kombinaciok.md), [03](03-dml.md) |
| ZH1 pótpót 4 | Csoportosítás, COUNT, LISTAGG, HAVING OR | [04](04-lekerdezes.md) |
| ZH1 pótpót 5 | Korrelált SUM és UPDATE, összesített feltétel | [03](03-dml.md) |
| ZH1 pótpót 6 | LEFT JOIN, COUNT, SUM CASE, többszintű rendezés | [04](04-lekerdezes.md) |
| ZH2 próba 1–2 | Paraméter nélküli objektumkonstruktor, objektum RETURN, kivétel | [07](07-tipusok.md) |
| ZH2 próba 3 | 0/1/több eredmény és LISTAGG | [05](05-plsql.md) |
| ZH2 próba 4 | Package, globális változó, szorzat, feltételes UPDATE, explicit kurzor | [00](00-kombinaciok.md), [06](06-kurzor.md), [08](08-package.md) |
| ZH2 1 | Kétparaméteres konstruktor, fix érték, típuslista | [07](07-tipusok.md) |
| ZH2 2 | Saját objektumlista visszaadása, kapcsolt lekérdezés | [07](07-tipusok.md) |
| ZH2 3 | SELECT INTO, külön kivételek, automatikusan kezelt explicit kurzor | [06](06-kurzor.md) |
| ZH2 4 | Package inicializáció, getter, küszöb alatti emelés, 0/1/több | [05](05-plsql.md), [08](08-package.md) |
| ZH2 pót 1 | Kétparaméteres konstruktor, fix alapérték, lista | [07](07-tipusok.md) |
| ZH2 pót 2 | Szülő létezésének ellenőrzése, lista, hiányzó szülőnél egy alapértelmezett elem | [07](07-tipusok.md) |
| ZH2 pót 3 | Csak OUT, szövegindexű tömb, bejárás és összefűzés | [00](00-kombinaciok.md), [06](06-kurzor.md) |
| ZH2 pót 4 | Privát változó, implicit kurzor, összeg, átlag, CASE, OUT, feltételes UPDATE | [08](08-package.md) |
| ZH3 próba 1 | Automatikus ID a mellékelt INSERT módosítása nélkül | [03](03-dml.md) |
| ZH3 próba 2 | Saját hibacsomag, PRAGMA EXCEPTION_INIT | [09](09-tranzakcio.md) |
| ZH3 próba 3 | Rekordszintű zárolás, ellenőrzés, UPDATE, hibakód, paraméterlog, továbbdobás | [09](09-tranzakcio.md) |
| ZH3 próba 4 | Dinamikus SQL, bindok, REF CURSOR, hibakezelés, erőforráslezárás | [10](10-dinamikus.md) |
| ZH3 próba 5 | Scheduler job, lejárt időpont, UPDATE, kézi indítás | [11](11-objektumok.md) |
| Ingatlanos pót 1–2 | Sémareset, adattípusok, táblák és megszorítások | [01](01-kornyezet.md), [02](02-tablak.md) |
| Ingatlanos pót 3 | Három sequence + trigger, változatlan INSERT | [03](03-dml.md) |
| Ingatlanos pót 4 | Többszörös JOIN, NVL, VIEW, SUM OVER, ROW_NUMBER | [04](04-lekerdezes.md) |
| Ingatlanos pót 5 | Archív tábla, MERGE tárolt eljárással | [03](03-dml.md) |
| Ingatlanos pót 6 | IN/OUT, explicit kurzor, szövegindexű tömb, CASE | [06](06-kurzor.md) |
| Ingatlanos pót 7 | Package, log tábla, default, táblazárolás, ellenőrzés, UPDATE, rollback | [09](09-tranzakcio.md) |
| Ingatlanos pót 8 | SQL objektumtípus-lista, opcionális dinamikus szűrők, bindok, BULK COLLECT, RAISE | [10](10-dinamikus.md) |

A két ZH3-próba PDF feladatainak szövege azonosnak bizonyult; a térkép ezért egyszer sorolja őket. Az előadásokat kiegészítő témák: index, tranzakció, trigger, ideiglenes tábla, speciális nézet, LOB, XML, NoSQL, MongoDB ([11](11-objektumok.md), [13](13-kiegeszito.md)). A térkép nem garantálja egy jövőbeli ZH ismeretlen feladatainak teljes lefedését, és nem hivatalos pontozási útmutató.
