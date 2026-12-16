# 00 – Több követelmény egy feladatszövegben

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/00.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.

[Vissza a feladatszöveg-keresőbe](README.md)

A feladat kérdésének minden igéjéhez válassz egy konstrukciót, majd rendezd azokat a megfelelő SQL-sorrendbe. Ezek önálló, új kutatólabos gyakorló példák; nem a korábbi feladatok kódjai.

## „Mindkét táblát töltsd fel egyetlen utasítással, legyen kapcsolat, legyen olyan szülő, akihez nincs gyermek”
Általános: INSERT ALL → INTO SZULO_TABLA(PK,ATTRIBUTUMOK) VALUES(…) → INTO GYERMEK_TABLA(PK,FK,ATTRIBUTUMOK) VALUES(…) → SELECT 1 FROM dual;. A rögzített FK egyezzen a szülő PK-val. A gyermek nélküli szülőre ne hivatkozz. A dátumokra TRUNC(SYSDATE) és ADD_MONTHS.

Teljes új példa, két önálló új táblával, előbb DDL, aztán egyetlen INSERT ALL.
```sql
CREATE TABLE labor_minta(id NUMBER PRIMARY KEY,megnevezes VARCHAR2(100) NOT NULL);
CREATE TABLE labor_vizsgalat(
    id NUMBER PRIMARY KEY,
    minta_id NUMBER NOT NULL REFERENCES labor_minta(id),
    vizsgalat_datum DATE NOT NULL
);
INSERT ALL
    INTO labor_minta(id,megnevezes) VALUES(1,'Viz')
    INTO labor_minta(id,megnevezes) VALUES(2,'Talaj')
    INTO labor_minta(id,megnevezes) VALUES(3,'Levego')
    INTO labor_vizsgalat(id,minta_id,vizsgalat_datum) VALUES(11,1,TRUNC(SYSDATE))
    INTO labor_vizsgalat(id,minta_id,vizsgalat_datum) VALUES(12,1,ADD_MONTHS(TRUNC(SYSDATE),-1))
    INTO labor_vizsgalat(id,minta_id,vizsgalat_datum) VALUES(13,2,TRUNC(SYSDATE)+7)
SELECT 1 FROM dual;
SELECT m.id,COUNT(v.id) AS darab
FROM labor_minta m LEFT JOIN labor_vizsgalat v ON v.minta_id=m.id
GROUP BY m.id ORDER BY m.id;
```
Elvárt 2,1,0 kapcsolódó rekord. Ha adatbázis-beállítás miatt az azonnali FK ellenőrzés akadályozná az egyutasításos feltöltést, a megengedett sématervezéskor DEFERRABLE constraint lehet alternatíva, de a feladat előírásait kell követni. Ezt a konkrét többtáblás példát Oracle-en külön ellenőrizd.

## „Az összes szülő és darabszám, akkor is ha nincs, kis/nagybetűs karakterkeresés, kevesebb mint N”
Lépések: FROM SZULO_TABLA s → LEFT JOIN GYERMEK_TABLA g ON g.SZULO_ID=s.ID → WHERE UPPER(s.SZOVEG_OSZLOP) LIKE '%A%' → GROUP BY s.ID,s.SZOVEG_OSZLOP → HAVING COUNT(g.ID)<N. Ha gyermekfeltétel is van és meg kell őrizni a pár nélküli szülőt, tedd az ON-ba.

```sql
SELECT a.id,a.nev,COUNT(m.id) AS darab
FROM allomas a LEFT JOIN muszer m ON m.allomas_id=a.id
WHERE UPPER(a.nev) LIKE '%E%'
GROUP BY a.id,a.nev
HAVING COUNT(m.id)<2
ORDER BY a.id;
```
A kezdeti adatokkal a Keleti állomás (3) 0 rekordja megmarad.

## „Szinkronizálás egyetlen utasítással”, „már létező rekordot is frissítsen”
Először a szükséges archív tábla és PK. Ezután MERGE INTO cél USING forrás ON kulcs. Csak hiányzó kéréshez a MATCHED ágat hagyd el. Frissítés is előírt: WHEN MATCHED THEN UPDATE.

```sql
CREATE TABLE muszer_kivonat AS
SELECT id,sorozatszam,tartomany FROM muszer WHERE 1=0;
ALTER TABLE muszer_kivonat ADD CONSTRAINT muszer_kivonat_pk PRIMARY KEY(id);
MERGE INTO muszer_kivonat c USING muszer f ON(c.id=f.id)
WHEN MATCHED THEN UPDATE SET c.sorozatszam=f.sorozatszam,c.tartomany=f.tartomany
WHEN NOT MATCHED THEN INSERT(id,sorozatszam,tartomany)
VALUES(f.id,f.sorozatszam,f.tartomany);
SELECT COUNT(*) FROM muszer_kivonat;
```
Futtasd újra csak a MERGE-t. 4 sor marad, nem 8. Ha csak beszúrást kér a feladat, használd a [03. fejezet](03-dml.md) egyszerűbb változatát.

## „Az értéket két mező szorzataként add vissza; ha nincs adat -1, túl sok -2”
Minta: SELECT ELSO_SZAM_OSZLOP,MASODIK_SZAM_OSZLOP INTO v_elso,v_masodik FROM TABLA WHERE KULCS=p_id; RETURN v_elso*v_masodik; külön kivételágak.

Új példa: a műszer tartománya és a mérésérték szorzata egy mérés azonosítója alapján.
```sql
CREATE OR REPLACE FUNCTION fnc_sulyozott_meres(p_id NUMBER)
RETURN NUMBER IS
    v_tartomany NUMBER;
    v_ertek NUMBER;
BEGIN
    SELECT m.tartomany,r.ertek INTO v_tartomany,v_ertek
    FROM meres r JOIN muszer m ON m.id=r.muszer_id WHERE r.id=p_id;
    RETURN v_tartomany*v_ertek;
EXCEPTION
    WHEN NO_DATA_FOUND THEN RETURN -1;
    WHEN TOO_MANY_ROWS THEN RETURN -2;
END;
/
SELECT fnc_sulyozott_meres(1) FROM dual;
SELECT fnc_sulyozott_meres(-1) FROM dual;
```
Elvárt 720, -1. A SELECT és INTO sorrendje egyezzen.

## „Egyetlen OUT, IN nincs; szöveges indexű tömb; fűzd össze”
Minta: PROCEDURE ELJARAS_NEV(p_lista OUT VARCHAR2); TYPE ... INDEX BY VARCHAR2; FOR r IN (SELECT ID,SZOVEG_OSZLOP FROM TABLA) LOOP ...; FIRST/NEXT; a listát OUT-ba rendeld.

```sql
CREATE OR REPLACE PROCEDURE prc_muszerlista(p_lista OUT VARCHAR2)
IS
    TYPE t_lista IS TABLE OF VARCHAR2(30) INDEX BY VARCHAR2(50);
    v_tomb t_lista;
    v_index VARCHAR2(50);
BEGIN
    FOR r IN (SELECT id,sorozatszam FROM muszer) LOOP
        v_tomb(TO_CHAR(r.id)):=r.sorozatszam;
    END LOOP;
    p_lista:=NULL;
    v_index:=v_tomb.FIRST;
    WHILE v_index IS NOT NULL LOOP
        IF p_lista IS NOT NULL THEN p_lista:=p_lista||' | '; END IF;
        p_lista:=p_lista||v_tomb(v_index);
        v_index:=v_tomb.NEXT(v_index);
    END LOOP;
END;
/
SET SERVEROUTPUT ON
DECLARE v_lista VARCHAR2(4000);
BEGIN prc_muszerlista(v_lista); DBMS_OUTPUT.PUT_LINE(v_lista); END;
/
```
Elvárt LAB-A | LAB-B | LAB-C | LAB-D a kiinduló adatokkal. Ha nincs eredmény, az OUT NULL; ha előírt helyettesítés van, NVL-lel állítsd be.

## „0/1/több eredmény”, „külön kivételág”, „kiírja vagy visszaadja”
Ha konzolra kérik: PROCEDURE + DBMS_OUTPUT.PUT_LINE. Ha visszatérési értéket kérnek: FUNCTION + RETURN. Ha OUT kimenetet kérnek: PROCEDURE + paraméter értékadás. Az ágak megegyeznek: COUNT(*) INTO, 0 eset, 1 eset SELECT INTO, több eset LISTAGG. A pontos szövegeket a követelményből válaszd. A teljes működő függvénypélda az [05. fejezetben](05-plsql.md), a csomagba építés az [08. fejezetben](08-package.md).
