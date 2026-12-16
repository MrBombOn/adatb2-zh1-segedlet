# 04 – Lekérdezések és nézetek

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/04.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.

[Vissza a feladatszöveg-keresőbe](README.md) | [Gyakorló adatbázis](gyakorlas/init.sql)

## „Listázd ki…”, „jelenjen meg…”, „rendezd…”
A SELECT adja meg a kimeneti oszlopokat, FROM a forrást, WHERE a feltételt, ORDER BY a rendezést. Az ASC növekvő, DESC csökkenő. Az alias csak rövid név; az ORDER BY használhat SELECT aliast, a WHERE nem. DISTINCT azonos eredménysorokat von össze.

Általános szerkezet:
```sql
SELECT t.KULCS_OSZLOP, t.SZOVEG_OSZLOP, t.NUMERIKUS_OSZLOP AS SZAMITOTT_NEV
FROM FORRAS_TABLA t
WHERE t.NUMERIKUS_OSZLOP > 10
ORDER BY t.NUMERIKUS_OSZLOP DESC, t.KULCS_OSZLOP;
```
A szaknyelvi helyőrzőket a feladat konkrét neveire cseréld a saját megoldásodban. A feltételt és rendezést a követelmény határozza meg.

Új példa: működő, 30-nál nagyobb tartományú műszerek listája.
```sql
SELECT id,sorozatszam,tartomany
FROM muszer
WHERE allapot='UZEMEL' AND tartomany>30
ORDER BY tartomany DESC,id;
```
AND: mindkettő; OR: legalább egyik; BETWEEN: a két határ is beletartozik; IS NULL / IS NOT NULL: hiányzó érték tesztelése. Nem = NULL. Összetett feltételeknél zárójelezz.

## „Akkor is, ha nem tartozik hozzá…”, „az összes szülő jelenjen meg”

```sql
SELECT s.SZULO_NEV,g.GYERMEK_ERTEK
FROM SZULO_TABLA s
LEFT JOIN GYERMEK_TABLA g ON g.SZULO_ID=s.ID;
```
INNER JOIN (JOIN) csak párok. LEFT JOIN minden bal oldali sort megőriz; a hiányzó gyermek oszlopai NULL. RIGHT JOIN tükörkép; FULL OUTER JOIN mindkét oldal hiányait megőrzi. CROSS JOIN minden kombináció. További táblák külön JOIN-nal, FK=PK feltétellel.

Új teljes példa: minden kutatóállomás és az eszköze, a hiányzó helyett szöveg.
```sql
SELECT a.nev,NVL(m.sorozatszam,'Nincs muszer') AS muszer
FROM allomas a LEFT JOIN muszer m ON m.allomas_id=a.id
ORDER BY a.id,m.id;
```
Ha a gyermekre feltételt adsz és a gyermektelen szülő is kell, a gyermek feltétele az ON-ba kerül, nem a WHERE-be.

## „Helyettesítsd a hiányzó adatot”, „tartalmazza a karaktert”
| Kérés | Szintaxis | Példa |
|---|---|---|
| NULL helyettesítése | NVL(kifejezés,pótlás) | NVL(r.ertek,0) |
| első nem NULL | COALESCE(a,b,c) | COALESCE(r.ertek,0) |
| hossz | LENGTH(szöveg) | LENGTH(a.nev) |
| kis/nagybetű | LOWER, UPPER | UPPER(a.nev) |
| részszöveg | SUBSTR(szöveg,kezdőhely,hossz) | SUBSTR(a.nev,1,3) |
| keresés helye (0 ha nincs) | INSTR | INSTR(a.nev,'a') |
| cserélés | REPLACE | REPLACE(a.nev,' ','_') |
| szóköz levágása | TRIM | TRIM(a.nev) |
| kerekítés | ROUND | ROUND(r.ertek,2) |
| levágás | TRUNC | TRUNC(r.ertek,1) |
| abszolút érték | ABS | ABS(r.ertek) |
| maradék | MOD | MOD(r.id,2) |
| konverzió | TO_CHAR / TO_NUMBER / TO_DATE | TO_CHAR(r.id), TO_NUMBER('42'), TO_DATE('2026-01-15','YYYY-MM-DD') |
| dátumformázás | TO_CHAR | TO_CHAR(r.meres_datum,'YYYY-MM-DD') |

LIKE: 'A%' eleje, '%A' vége, '%A%' bárhol, '_A%' második karakter. % nulla vagy több, _ pontosan egy. Kis/nagybetűtől független keresés UPPER(oszlop) LIKE UPPER(minta). A || összefűzés, szöveg literál egyszeres idézőjelben. A TO_DATE és TO_NUMBER formátuma NLS-függő lehet; explicit maszkkal dolgozz.

Új példa: E-t tartalmazó állomásnevek és az első három karakterük.
```sql
SELECT nev,SUBSTR(nev,1,3) AS rovid,LENGTH(nev) AS hossz
FROM allomas WHERE UPPER(nev) LIKE '%E%';
```

## „Csoportosítva”, „darabszám”, „legalább”, „összefűzve, elválasztva, ABC-sorrendben”
```sql
SELECT s.ID,s.CSOPORTOSITO_NEV,COUNT(g.ID) AS DARAB,
       NVL(SUM(g.ERTEK_OSZLOP),0) AS OSSZEG,
       LISTAGG(g.SZOVEG_OSZLOP,' | ')
           WITHIN GROUP (ORDER BY g.SZOVEG_OSZLOP,g.ID) AS LISTA
FROM SZULO_TABLA s
LEFT JOIN GYERMEK_TABLA g ON g.SZULO_ID=s.ID
GROUP BY s.ID,s.CSOPORTOSITO_NEV
HAVING COUNT(g.ID)>=1;
```
COUNT(*) minden sort számol, LEFT JOIN esetén a pár nélküli szülőt is; COUNT(g.ID) ekkor 0. COUNT(DISTINCT g.ID) egyedi értékek. SUM/AVG/MIN/MAX NULL-t figyelmen kívül hagy, üres halmazon NULL. WHERE az eredeti sorokat, HAVING a csoportokat szűri. A nem aggregált SELECT oszlopok a GROUP BY-ba kerülnek. LISTAGG: elválasztó tetszőleges szöveg; ORDER BY név vagy más előírt kulcs. 11g R2-ben 4000 bájt a SQL-kimenet, nincs ON OVERFLOW.

Új teljes példa: legfeljebb két működő műszerrel rendelkező állomások (a nullás is), műszerek sorozatszámai pontosvesszővel elválasztva.
```sql
SELECT a.id,a.nev,COUNT(m.id) AS darab,
       NVL(LISTAGG(m.sorozatszam,'; ')
         WITHIN GROUP(ORDER BY m.sorozatszam,m.id),'-') AS lista
FROM allomas a
LEFT JOIN muszer m ON m.allomas_id=a.id AND m.allapot='UZEMEL'
GROUP BY a.id,a.nev
HAVING COUNT(m.id)<=2
ORDER BY a.id;
```
Csak pozitív darab: HAVING COUNT(m.id)>0. Legalább 2 vagy külön kód: HAVING COUNT(m.id)>=2 OR a.kod='A01' (a kodot a GROUP BY-ba is vedd be). Elválasztó '#', ', ', ' | ', '; ' – a feladat szerint.

## „Minden X feletti rekordért 1 pont, egyébként 0”
```sql
CASE WHEN FELTETEL THEN EREDMENY1 ELSE EREDMENY2 END
SUM(CASE WHEN FELTETEL THEN 1 ELSE 0 END)
```
SQL CASE kifejezés END-del zárul. Az első igaz ág nyer, ELSE hiányában NULL. Ha a CASE eredményét összesíteni kell, SUM köré.

Új példa: minden műszer, mérésdarab és 15 feletti mérések száma.
```sql
SELECT m.id,m.sorozatszam,COUNT(r.id) AS meres_db,
       SUM(CASE WHEN r.ertek>15 THEN 1 ELSE 0 END) AS magas_db
FROM muszer m LEFT JOIN meres r ON r.muszer_id=m.id
GROUP BY m.id,m.sorozatszam
ORDER BY meres_db DESC,magas_db DESC,m.id;
```

## „Minden sor mellett a csoport összege”, „csoporton belüli sorszám”
```sql
SUM(NUMERIKUS_OSZLOP) OVER(PARTITION BY CSOPORT_OSZLOP)
ROW_NUMBER() OVER(PARTITION BY CSOPORT_OSZLOP
                  ORDER BY NUMERIKUS_OSZLOP DESC, EGYEDI_KULCS)
```
GROUP BY összevon, OVER nem. SUM, COUNT, AVG, MIN, MAX OVER is lehet. Ha OVER-ben ORDER BY is szerepel, az ablakkeret számít: egyszerű csoportösszeghez ne adj ORDER BY-t. ROW_NUMBER egyedi sorszám, RANK holtverseny kihagyással, DENSE_RANK kihagyás nélkül. Analitikus eredményre külső SELECT-ben szűrj.

Új teljes nézet: minden állomás és műszer, helyettesítések, állomásonkénti összeg és tartomány szerinti sorszám.
```sql
CREATE OR REPLACE VIEW vw_allomas_muszer AS
SELECT a.id AS allomas_id,a.nev,
       NVL(m.sorozatszam,'Nincs muszer') AS sorozatszam,
       NVL(m.tartomany,0) AS tartomany,
       SUM(NVL(m.tartomany,0)) OVER(PARTITION BY a.id) AS allomas_osszeg,
       CASE WHEN m.id IS NOT NULL THEN
          ROW_NUMBER() OVER(PARTITION BY a.id ORDER BY m.tartomany DESC,m.id)
       END AS sorszam
FROM allomas a LEFT JOIN muszer m ON m.allomas_id=a.id;
SELECT * FROM vw_allomas_muszer ORDER BY allomas_id,sorszam;
```
CREATE VIEW elmenti a lekérdezést, nem másolja az adatokat. Számított oszlopoknak alias. A nézet lekérdezésekor ORDER BY szükséges, ha garantált sorrendet akarsz.

## „ABC-sorrendben a legutolsó”, „első N”, „legdrágább csoportonként”
```sql
SELECT * FROM (SELECT * FROM FORRAS_TABLA ORDER BY RENDEZO_OSZLOP DESC,ID)
WHERE ROWNUM=1;
```
Először rendezz, utána ROWNUM. Oracle 11g-ben nincs LIMIT / FETCH FIRST. ROWNUM<=N az első N. Egy szülő minden gyermekéhez előbb válaszd ki a szülőt.

Új teljes példa: E-t tartalmazó állomások közül ABC-sorrendben a legutolsó és minden eszköze.
```sql
SELECT a.nev,m.sorozatszam
FROM (SELECT * FROM
      (SELECT * FROM allomas WHERE UPPER(nev) LIKE '%E%' ORDER BY nev DESC,id)
      WHERE ROWNUM=1) a
LEFT JOIN muszer m ON m.allomas_id=a.id;
```
Variáció: minden állomás legnagyobb tartományú műszere, holtversennyel.
```sql
SELECT * FROM (
  SELECT m.*,DENSE_RANK() OVER(PARTITION BY allomas_id ORDER BY tartomany DESC) AS rang
  FROM muszer m
) WHERE rang=1;
```
Hiba: ORA-00979 GROUP BY hiány; ORA-01489 túl hosszú LISTAGG; ORA-00918 nem egyértelmű oszlop; ORA-00904 rossz oszlop vagy nem használható alias.

## Újrafuttatás
CREATE OR REPLACE VIEW általában ismételhető; meglévő tábla névütközése esetén nem helyettesíti a DROP-ot. [Részletes útmutató](UJRAFUTTATAS.md).
