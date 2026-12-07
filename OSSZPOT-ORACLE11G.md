# Adatbázisok 2 | Oracle 11g összpót-felkészítő

**Otthoni gyakorláshoz.** A ZH-n az oktatói szabályok érvényesek; az AI használata tilos. A minták egy kitalált készletnyilvántartáson futtathatók: nem oktatói feladatsorok és nem igénylik a saját sémád vagy az éles adataid módosítását.

**Lefedettség:** a [ZH1 tématérképe](COURSE-COVERAGE.md) és a korábban begyakorolt ZH2-minták alapján. A ZH3 és a szóbeli hivatalos tétellistáját nem tudtam ellenőrizni: a végén lévő kiegészítések nem igazolt ZH3-követelmények. A példák Oracle 11g szintaxisra készültek; élő Oracle-példányon nem futtattam őket.

## 1. Felismerő cheatsheet

| Ha ezt látod a feladatban… | Ezt vedd elő | Ezt ellenőrizd |
|---|---|---|
| „egyedi, kötelező, csak pozitív, hivatkozzon” | PK, UNIQUE, NOT NULL, CHECK, FK | A CHECK önmagában átengedi a NULL-t. |
| „azok is, akiknek nincs…” | LEFT JOIN | A jobb oldali szűrés az ON-ban, különben kiesnek a pár nélküli sorok. |
| „csoportonként hány / átlag / összeg” | GROUP BY; feltétel az összesítésre: HAVING | LEFT JOIN-nál COUNT(jobb.pk), nem COUNT(*). |
| „nincs hozzá bejegyzés” | NOT EXISTS | A NOT IN problémás, ha az allekérdezés NULL-t adhat. |
| „legjobb N” / „csoportonként legjobb N” | rendezett allekérdezés + ROWNUM / ROW_NUMBER() | Holtversenyhez adj stabil másodlagos rendezést; 11g-ben nincs FETCH FIRST. |
| „összefésül/update vagy insert” | MERGE | Egy célrekordhoz egy forrássor illeszkedjen. |
| „egy értéket adjon vissza” | FUNCTION, SELECT INTO, RETURN | 0 sor: NO_DATA_FOUND; több: TOO_MANY_ROWS. |
| „műveletet végezzen / írja ki” | PROCEDURE, DBMS_OUTPUT.PUT_LINE | A DBMS Output legyen bekapcsolva az aktuális sessionben. |
| „minden találaton menjen végig” | FOR rec IN (SELECT …) LOOP | A ciklus automatikusan nyit, olvas és zár; nulla találatnál nem fut le. |
| „több összetartozó mezőt adjon vissza” | AS OBJECT, konstruktor | SQL-típushoz CREATE TYPE jog szükséges. |
| „adjon vissza egy listát” | Nested table + konstruktor, EXTEND vagy BULK COLLECT | Üres lista és NULL lista nem ugyanaz. |
| „egy név alá több művelet” | PACKAGE spec + body | A spec a felület; a body-ban ugyanaz az aláírás. |
| „beszúrás/frissítés esetén automatikusan” | Trigger, :NEW / :OLD | Sortrigger és utasítástrigger nem ugyanaz. |

## 2. Gyakorlóséma: futtasd egyszer a saját tesztsémádban

PL/SQL Developerben nézd meg a kapcsolatot: `SELECT USER FROM dual;`. Ne SYSTEM-ként futtasd a gyakorlópéldát. Futtasd a CREATE/INSERT utasításokat sorrendben. A lentebbi `/` a script-/Command Window elválasztója; egyetlen PL/SQL blokk SQL Window-ban való futtatásakor ne küldd a `/` jelet az adatbázisnak.

```sql
CREATE TABLE gyak_kategoria (
  id NUMBER CONSTRAINT gyak_kat_pk PRIMARY KEY,
  nev VARCHAR2(50) CONSTRAINT gyak_kat_nev_nn NOT NULL
);
CREATE TABLE gyak_cikk (
  id NUMBER CONSTRAINT gyak_cikk_pk PRIMARY KEY,
  kategoria_id NUMBER CONSTRAINT gyak_cikk_kat_fk REFERENCES gyak_kategoria(id),
  nev VARCHAR2(50) NOT NULL,
  ar NUMBER(10,2) DEFAULT 0 NOT NULL CHECK (ar >= 0)
);

INSERT ALL
  INTO gyak_kategoria VALUES (1, 'Iroda')
  INTO gyak_kategoria VALUES (2, 'Kert')
  INTO gyak_kategoria VALUES (3, 'Üres')
SELECT 1 FROM dual;
INSERT ALL
  INTO gyak_cikk VALUES (10, 1, 'Toll', 400)
  INTO gyak_cikk VALUES (11, 1, 'Mappa', 800)
  INTO gyak_cikk VALUES (12, 2, 'Kanna', 1400)
SELECT 1 FROM dual;
COMMIT;
```

## 3. SQL és adatbázis-objektumok (ZH1)

**Gondolkodási sorrend:** FROM/JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY. A WHERE sorokat, a HAVING csoportokat szűr. Gondold végig előre: mi legyen egy üres kategóriával?

```sql
SELECT k.nev, COUNT(c.id) AS darab, NVL(SUM(c.ar), 0) AS osszesen
FROM gyak_kategoria k
LEFT JOIN gyak_cikk c ON c.kategoria_id = k.id
GROUP BY k.id, k.nev
ORDER BY k.id;
-- Iroda 2, 1200; Kert 1, 1400; Üres 0, 0.

SELECT k.nev FROM gyak_kategoria k
WHERE NOT EXISTS (
  SELECT 1 FROM gyak_cikk c WHERE c.kategoria_id = k.id
);
-- Üres

SELECT id, nev, ar FROM (
  SELECT id, nev, ar FROM gyak_cikk ORDER BY ar DESC, id
) WHERE ROWNUM <= 2;
-- Kanna, Mappa

SELECT nev, ar FROM (
  SELECT nev, ar, ROW_NUMBER() OVER
    (PARTITION BY kategoria_id ORDER BY ar DESC, id) AS rn
  FROM gyak_cikk
) WHERE rn = 1;
-- Mappa, Kanna (a végső sorrendhez külső ORDER BY kell)
```

- **Nézet:** `CREATE VIEW gyak_olcso AS SELECT id, nev FROM gyak_cikk WHERE ar < 1000;`. Az egyszerű nézet lekérdezést tárol, nem másolatot.
- **CTAS:** `CREATE TABLE gyak_masolat AS SELECT * FROM gyak_cikk;`. Nem teljes sémaklón: kulcsokat, indexeket és jogosultságokat külön ellenőrizz.
- **Dátum:** `DATE '2026-12-07'` független a session formátumától. Egy teljes nap: `datum >= DATE '2026-12-07' AND datum < DATE '2026-12-08'`.
- **Halmazok:** UNION kiszedi az ismétlést, UNION ALL megtartja; INTERSECT közös sorok, MINUS csak az elsőben lévő sorok. Az oszlopok száma és adattípuscsoportja egyezzen.
- **Séma és jogosultság:** a userhez tartozik a séma. Bejelentkezéshez CREATE SESSION, táblához CREATE TABLE és megfelelő tablespace-kvóta kell. Más sémabeli táblához objektumjog is kellhet; a definer-rights tárolt egység fordításához közvetlen grant szükséges, nem csak szerepkör. A szinonima rövid név, nem jogosultság.
- **Tranzakció:** UPDATE/INSERT/DELETE/MERGE után ellenőrizd az eredményt, és dönts COMMIT/ROLLBACK-ről. Az Oracle a szintaktikailag érvényes DDL előtt implicit COMMIT-ot hajt végre, és sikeres DDL után is commitol; ne tegyél DDL-t a visszagörgetni kívánt DML közé.
- **Több táblába:** `INSERT ALL` minden igaz WHEN ágat lefuttat, `INSERT FIRST` az elsőt. A feltételes INSERT ágaiban a forrás-SELECT oszlopait használd.
- **Módosítás + beszúrás**, próbán `ROLLBACK`-kel:

```sql
SAVEPOINT gyak_merge_elott;
MERGE INTO gyak_cikk c
USING (SELECT 10 id, 1 kat, 'Toll' nev, 500 ar FROM dual) f
ON (c.id = f.id)
WHEN MATCHED THEN UPDATE SET c.ar = f.ar
WHEN NOT MATCHED THEN INSERT (id, kategoria_id, nev, ar)
  VALUES (f.id, f.kat, f.nev, f.ar);
SELECT ar FROM gyak_cikk WHERE id = 10; -- 500
ROLLBACK TO gyak_merge_elott;
```

## 4. PL/SQL: egy sor, több sor, módosítás (ZH2)

**Egyszerű szabály:** SQL mondja meg, mely sorok kellenek. PL/SQL azt, hogy mit csinálj velük. `%TYPE` átveszi az oszlop típusát, a `%ROWTYPE` egy teljes sor mezőit adja. Numerikus FOR-ciklusnál a határok befoglalók. Értékadáshoz `:=`, összehasonlításhoz `=`.

```sql
CREATE OR REPLACE FUNCTION gyak_cikk_nev(p_id IN gyak_cikk.id%TYPE)
  RETURN VARCHAR2 IS
  v_nev gyak_cikk.nev%TYPE;
BEGIN
  SELECT c.nev INTO v_nev FROM gyak_cikk c WHERE c.id = p_id;
  RETURN v_nev;
EXCEPTION
  WHEN NO_DATA_FOUND THEN RETURN NULL;
END;
/
SELECT gyak_cikk_nev(10), gyak_cikk_nev(999) FROM dual;
-- Toll, NULL; a PK miatt ebben a mintában több sor nem lehet.
```

```sql
CREATE OR REPLACE PROCEDURE gyak_ar_modosit(
  p_id IN gyak_cikk.id%TYPE, p_ar IN gyak_cikk.ar%TYPE
) IS
BEGIN
  IF p_ar IS NULL OR p_ar < 0 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Érvénytelen ár');
  END IF;
  UPDATE gyak_cikk SET ar = p_ar WHERE id = p_id;
  IF SQL%ROWCOUNT = 0 THEN
    RAISE_APPLICATION_ERROR(-20002, 'Nincs ilyen cikk');
  END IF;
END;
/
BEGIN
  gyak_ar_modosit(10, 450);
  FOR r IN (SELECT nev, ar FROM gyak_cikk ORDER BY id) LOOP
    DBMS_OUTPUT.PUT_LINE(r.nev || ': ' || r.ar);
  END LOOP;
  ROLLBACK; -- csak a tiszta gyakorló-sessionben
END;
/
```

**Figyelj:** ne nyelj le minden hibát `WHEN OTHERS THEN NULL`-lal. A `COUNT(*)` skalár aggregálás GROUP BY nélkül akkor is egy sort ad (0), ha nincs találat. Az `OUT` paraméter kimenet, `IN OUT` be- és kimenet; ne keverd össze a függvény RETURN értékével.

## 5. Objektum, konstruktor, gyűjtemény, package (ZH2)

A konstruktor **új példányt** készít; nem INSERT. Az alapértelmezett konstruktor attribútumokat vár; itt külön paraméter nélküli változatot is adunk. A package spec azt mondja meg, mit hívhat kívülről a program; a body tartalmazza a megvalósítást és a privát részeket.

```sql
CREATE OR REPLACE TYPE gyak_cikk_obj AS OBJECT (
  id NUMBER,
  nev VARCHAR2(50),
  CONSTRUCTOR FUNCTION gyak_cikk_obj RETURN SELF AS RESULT
);
/
CREATE OR REPLACE TYPE BODY gyak_cikk_obj AS
  CONSTRUCTOR FUNCTION gyak_cikk_obj RETURN SELF AS RESULT IS
  BEGIN
    SELF.id := -1;
    SELF.nev := 'Ismeretlen';
    RETURN;
  END;
END;
/
CREATE OR REPLACE TYPE gyak_cikk_lista AS TABLE OF gyak_cikk_obj;
/
CREATE OR REPLACE PACKAGE gyak_keszlet AS
  FUNCTION egy(p_id IN NUMBER) RETURN gyak_cikk_obj;
  FUNCTION lista(p_kat IN NUMBER) RETURN gyak_cikk_lista;
END gyak_keszlet;
/
CREATE OR REPLACE PACKAGE BODY gyak_keszlet AS
  FUNCTION egy(p_id IN NUMBER) RETURN gyak_cikk_obj IS
    v gyak_cikk_obj;
  BEGIN
    SELECT gyak_cikk_obj(c.id, c.nev) INTO v
    FROM gyak_cikk c WHERE c.id = p_id;
    RETURN v;
  EXCEPTION
    WHEN NO_DATA_FOUND THEN RETURN gyak_cikk_obj();
  END;

  FUNCTION lista(p_kat IN NUMBER) RETURN gyak_cikk_lista IS
    v_lista gyak_cikk_lista := gyak_cikk_lista();
    CURSOR c_cikk IS
      SELECT id, nev FROM gyak_cikk
      WHERE kategoria_id = p_kat ORDER BY id;
  BEGIN
    FOR r IN c_cikk LOOP
      v_lista.EXTEND;
      v_lista(v_lista.LAST) := gyak_cikk_obj(r.id, r.nev);
    END LOOP;
    RETURN v_lista;
  END;
END gyak_keszlet;
/
SELECT t.id, t.nev FROM TABLE(gyak_keszlet.lista(1)) t ORDER BY t.id;
-- Toll és Mappa; lista(3) üres, nem NULL.
```

**Gyors hibakeresés:** `SELECT name, type, line, position, text FROM user_errors ORDER BY name, type, sequence;`. Az ORA-00942 lehet rossz séma vagy hiányzó objektumjog; ORA-01031 hiányzó jogosultság; ORA-00001 egyediség; ORA-02291 hiányzó FK-szülő; ORA-01422 túl sok sor az egyértékű SELECT INTO-ban. Típusfordításnál előbb spec, aztán body, aztán függő típus vagy package.

## 6. Kiegészítő témák: nem igazolt ZH3-lista

- **Trigger:** automatikus eseménykezelő. `BEFORE INSERT OR UPDATE ON gyak_cikk FOR EACH ROW` esetén `:NEW.ar` az új érték; UPDATE-nél `:OLD.ar` a régi. Egyszerű ellenőrzésre először constraintet válassz. Normál triggerben nincs COMMIT. Sortriggerből ne kérdezd le ugyanazt a módosított táblát.
- **Sequence:** `CREATE SEQUENCE gyak_cikk_seq START WITH 100;`, ID-hoz `gyak_cikk_seq.NEXTVAL`; 11g-ben ne használj IDENTITY oszlopot. A sorszámokban lehetnek lyukak.
- **Index és terv:** index gyorsíthat olvasást, de írásnál költsége van. `EXPLAIN PLAN FOR SELECT * FROM gyak_cikk WHERE kategoria_id = 1;` majd `SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);`. A kis táblán a teljes táblaolvasás nem önmagában hiba; a becsült terv nem mért futás.
- **Oracle felépítés:** az instance memória és háttérfolyamatok, az adatbázis fájlok összessége. A tablespace logikai tároló, datafile a fizikai megfelelője; egy tablespace több adatfájlt is használhat. A redo a módosítások helyreállítását támogatja, az undo visszagörgetést és konzisztens olvasást.
- **Szóbelire:** magyarázd el egy saját példával a PK/FK/UNIQUE különbségét, a nézet és tábla közti eltérést, a tranzakció határát, a kurzor és a kollekció szerepét, illetve a package spec/body különbségét. Ez önellenőrzés, nem hivatalos tételsor.

## 7. Próba-összpót (90 perc) | külön feladat, nem az előző sorok másolása

1. **0–20 perc:** adj hozzá egy negyedik kategóriát és két cikket. Írj kategóriánként darabszámot és átlagárat visszaadó lekérdezést, az üres kategóriákkal együtt. Átlagár üres kategóriánál maradjon NULL.
2. **20–35 perc:** írd ki kategóriánként a két legdrágább cikket, azonos ár esetén kisebb ID-val elöl. Ellenőrizd úgy is, hogy az egyik kategóriának csak egy cikke van.
3. **35–55 perc:** írj `gyak_ar(p_id)` függvényt és egy eljárást, amely adott kategóriánál százalékosan módosítja az árakat. Külön teszteld a hiányzó ID-t, a 0%-ot és a negatív végeredményt.
4. **55–75 perc:** írj egy package-műveletet, amely a minimum ár fölötti cikkeket objektumlistában adja vissza. Külön teszteld az üres listát és azt, hogy minden visszaadott elem megfelel a feltételnek.
5. **75–90 perc:** nézd meg a `USER_ERRORS` nézetet. Futtasd a sikeres, üres és hibás bemeneteket; ellenőrizd a sorszámot, a NULL-t és azt, melyik módosítást commitoltad.

**Megoldókulcs vázlat:** (1) LEFT JOIN + COUNT(c.id) + AVG(c.ar); (2) ROW_NUMBER() OVER (PARTITION BY … ORDER BY ar DESC, id) → külső rn <= 2 és külső rendezés; (3) SELECT INTO + NO_DATA_FOUND; UPDATE ar = ROUND(ar * (1 + p_szazalek/100), 2), bemenetellenőrzés és SQL%ROWCOUNT; (4) üres konstruktor + FOR + EXTEND + objektumkonstruktor.

**Ha ma csak 30 perced van:** 10 perc JOIN/COUNT, 10 perc SELECT INTO + kivétel, 10 perc objektumlista + package. Minden résznél először mondd ki, mit vársz a kódtól, aztán nézd meg a kimenetet.

[Oracle 11gR2: SELECT INTO](https://docs.oracle.com/cd/E24693_01/appdev.11203/e17126/selectinto_statement.htm) · [Package-ek](https://docs.oracle.com/cd/E24693_01/appdev.11203/e17126/packages.htm) · [Objektumtípusok PL/SQL-ben](https://docs.oracle.com/cd/E24693_01/appdev.11203/e11822/adobjplsql.htm)
