# Mit írhatok az oszlop típusához és a VALUES után?

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

A típus a tábla létrehozásakor az oszlop neve után áll. Beszúráskor ugyanarra a helyre már az érték kerül. Egy mintaértékből nem mindig dönthető el a típus. A „0042” lehet darabszám vagy betű szerint megőrzendő azonosító.

| Mit kell tárolni? | Oszlopdefiníció | Érték az INSERT-ben | Mire figyelj? |
|---|---|---|---|
| Név, e-mail, telefon, vezető nullás kód | `nev VARCHAR2(80 CHAR)` | `'Őri Anna'`, `'0042'` | Változó hossz. A VARCHAR jelenleg a VARCHAR2 szinonimája, új Oracle-oszlophoz VARCHAR2-t írj. |
| Pontosan egy kódhely | `sav CHAR(1 CHAR)` | `'V'` | A CHAR fix hosszú, a rövidebb értéket szóköz tölti ki. Az engedett kódokat CHECK sorolja fel. |
| Nemzeti karakterkészletes szöveg | `jel NVARCHAR2(30)`, `kod NCHAR(2)` | `N'Őr'` | Akkor válaszd, ha ezt a karakterkészletet kérik. |
| Egész darabszám | `darab NUMBER(4,0)` | `0`, `42`, `-7` | Az előjelet külön CHECK korlátozza. A nulla skála tört bemenetet kerekíthet. |
| Pontos összeg, méret | `meret NUMBER(6,2)` | `1234.56`, `0.05` | Hat számjegy összesen, kettő a tizedesrész. Több tizedesjegy kerekedhet, a pontosság túllépése hiba. |
| Azonosító, általános numerikus érték | `id NUMBER` | `17` | A típus önmagában nem egyedi és nem generál értéket. |
| Közelítő lebegőpontos mérés | `jel BINARY_DOUBLE` vagy `BINARY_FLOAT` | `1.5d`, `1.5f` | Pontos pénzügyi értékhez NUMBER-t használj. A FLOAT Oracle-ben NUMBER-alapú, pontossága bináris számjegyekben adható meg. |
| Naptári nap vagy idő másodpercig | `kezdet DATE` | `DATE '2026-03-07'` | A dátumliterál éjfélt jelent. Időhöz például TO_DATE('2026-03-07 14:30','YYYY-MM-DD HH24:MI'). |
| Törtmásodperc | `merve TIMESTAMP(3)` | `TIMESTAMP '2026-03-07 14:30:12.345'` | Az időzónás változat TIMESTAMP WITH TIME ZONE. A WITH LOCAL TIME ZONE kiolvasáskor a munkamenet időzónáját használja. |
| Időtartam | `futas INTERVAL DAY TO SECOND` vagy `kor INTERVAL YEAR TO MONTH` | `INTERVAL '3' HOUR`, `INTERVAL '2-4' YEAR TO MONTH` | Időpont és időtartam eltérő műveletekre alkalmas. |
| Nagy szöveg vagy bináris állomány | `naplo CLOB`, `szoveg NCLOB`, `kep BLOB` | `TO_CLOB('első sor')`, `EMPTY_BLOB()` | Az üres LOB rendelkezik lokátorral. A NULL hiányzó érték. |
| Rövid bájtsor / külső fájl | `kulcs RAW(16)`, `fajl BFILE` | `HEXTORAW('0A1F')`, `BFILENAME('KEPEK','eg.png')` | A BFILE olvasásához adatbázisbeli DIRECTORY és szerveroldali fájl kell. |
| Igen/nem | `aktiv CHAR(1) CHECK (aktiv IN ('I','N'))` | `'I'`, `'N'` | Oracle 11g-ben BOOLEAN PL/SQL-változóban használható. Kötelező oszlophoz NOT NULL is kell. |

**Határok.** SQL-ben 11g-nél VARCHAR2 oszlopban legfeljebb 4000 bájt tárolható. A CHAR hosszszemantika karaktereket számol, a bájtkorlát is érvényes. PL/SQL-ben egy VARCHAR2 változó felső határa 32767 bájt. A hossz mérésére LENGTH, bájtokhoz LENGTHB használható. Egy aposztróf a szöveg belsejében kettőzhető, például `'O''Brien'`. A hiányzó érték `NULL`, idézőjelek nélkül, keresése `IS NULL`. [Oracle 11g adattípusok és teljes típusnyelvtan](https://docs.oracle.com/cd/E11882_01/server.112/e41084/sql_elements001.htm)

### Kipróbálható egyetlen lekérdezéssel

~~~sql
SELECT CAST('0042' AS VARCHAR2(4)) AS cimke,
       CAST(42.157 AS NUMBER(5,2)) AS kerekitve,
       TO_CHAR(DATE '2026-03-07','YYYY-MM-DD HH24:MI') AS idopont,
       LENGTH('O''Brien') AS hossz
FROM dual;
~~~

Az első érték megőrzi a két nullát. A második érték 42,16, az időpont éjfél, a hossz 7. A megjelenített tizedesjel munkamenetfüggő. Meglévő tábla pontos definícióját az alábbi lekérdezéssel nézheted meg.

~~~sql
SELECT column_name, data_type, data_precision, data_scale,
       char_length, char_used, nullable, data_default
FROM user_tab_columns
WHERE table_name = 'EG_MERES'
ORDER BY column_id;
~~~

**PL/SQL-ben** egy meglévő mezőhöz illő változó például `v_cim eg_meres.cim%TYPE;`, egy egész sor `v_sor eg_meres%ROWTYPE;`. Több visszaadandó sorhoz [SQL-objektum és táblatípus](../../HALADO/peldak/kereso.md), belső kulcs szerinti tároláshoz [asszociatív tömb](../../PROGRAM/peldak/kurzor.md) használható. Régi sémákban LONG és LONG RAW is előfordulhat. Új nagy mezőhöz rendszerint a CLOB vagy BLOB illik. A ROWID és UROWID sorcím tárolására szolgál.

---

**Ellenőrzés a továbblépés előtt.** A dátumot, számot és szövegkódot helyes literállal tudod megadni.

[← Saját séma · belépés, létrehozás vagy folytatás](../../SEMA/peldak/sema.md) · [Következő → 1 · A rajztól a működő idegen kulcsig](kulcs.md) · [Elakadtam](../../HIBAKERESO/README.md)
