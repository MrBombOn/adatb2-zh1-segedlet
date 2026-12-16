# 11 – Ütemezés, triggerek, index, nézetek és speciális táblák

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/11.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.
[Vissza](README.md)

## „Hozz létre ütemezett feladatot”, „lejárt határidő”, „kézzel is indítható”
Az ütemezett job az adatbázisban fut. Jogosultság: SYSTEM kapcsolatban GRANT CREATE JOB TO SEMA_TULAJDONOS; majd vissza a gyakorlósémába. Először készítsd el az eljárást, utána a DBMS_SCHEDULER.CREATE_JOB hívást. A futtató eljárás tranzakcióját az önálló job igénye szerint kezeld.

Általános:
```sql
BEGIN
    DBMS_SCHEDULER.CREATE_JOB(
        job_name=>'JOB_NEV',
        job_type=>'STORED_PROCEDURE',
        job_action=>'ELJARAS_NEV',
        start_date=>SYSTIMESTAMP,
        repeat_interval=>'FREQ=DAILY;BYHOUR=8;BYMINUTE=0;BYSECOND=0',
        enabled=>FALSE,
        auto_drop=>FALSE);
END;
/
BEGIN DBMS_SCHEDULER.RUN_JOB('JOB_NEV',use_current_session=>TRUE); END;
/
```
enabled FALSE esetén nincs automatikus futás; kézi tesztelés után szükség szerint ENABLE. FREQ MINUTELY, HOURLY, DAILY, WEEKLY; INTERVAL; BYHOUR, BYMINUTE, BYSECOND. A tényleges időzítés a feladat szerint. Ha nincs konkrét idő, jelöld, mit választottál.

Új példa: a lejárt, el nem végzett ellenőrzéssel rendelkező működő műszert állítsd VIZSGALAT állapotba.
```sql
CREATE TABLE ellenorzes(
    id NUMBER PRIMARY KEY,muszer_id NUMBER NOT NULL REFERENCES muszer(id),
    hatarido DATE NOT NULL,elvegezve CHAR(1) DEFAULT 'N' NOT NULL
);
INSERT INTO ellenorzes(id,muszer_id,hatarido) VALUES(1,101,TRUNC(SYSDATE)-2);
COMMIT;
CREATE OR REPLACE PROCEDURE prc_lejart_ellenorzes IS
BEGIN
    UPDATE muszer m SET allapot='VIZSGALAT'
    WHERE m.allapot='UZEMEL' AND EXISTS(
        SELECT 1 FROM ellenorzes e WHERE e.muszer_id=m.id
        AND e.hatarido<SYSDATE AND e.elvegezve='N');
    COMMIT;
EXCEPTION WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('prc_lejart_ellenorzes: '||SQLERRM);
    ROLLBACK;
    RAISE;
END;
/
BEGIN
    DBMS_SCHEDULER.CREATE_JOB(
        job_name=>'JOB_LABOR_ELLENORZES',
        job_type=>'STORED_PROCEDURE',job_action=>'PRC_LEJART_ELLENORZES',
        start_date=>SYSTIMESTAMP,repeat_interval=>'FREQ=DAILY',
        enabled=>FALSE,auto_drop=>FALSE);
END;
/
BEGIN DBMS_SCHEDULER.RUN_JOB('JOB_LABOR_ELLENORZES',use_current_session=>TRUE); END;
/
SELECT id,allapot FROM muszer WHERE id=101;
SELECT job_name,enabled,state FROM user_scheduler_jobs;
SELECT job_name,status,actual_start_date FROM user_scheduler_job_run_details;
-- Ha valóban rendszeres futás szükséges:
BEGIN DBMS_SCHEDULER.ENABLE('JOB_LABOR_ELLENORZES'); END;
/
-- Gyakorlás végén kapcsold ki:
BEGIN DBMS_SCHEDULER.DISABLE('JOB_LABOR_ELLENORZES'); END;
/
```
A kézi futtatás is módosítja és véglegesíti az adatot. A példát utoljára futtasd, vagy reseteld a sémát. Háttérfutáskor DBMS_OUTPUT nem mindig jelenik meg a kliensben, a futásnaplót ellenőrizd. ORA-27477: job már létezik, ORA-27475: ismeretlen job, ORA-27486: hiányzó jogosultság.

## „Naplózd a régi és új értéket”, „módosításkor fusson automatikusan”
```sql
CREATE OR REPLACE TRIGGER TRIGGER_NEV
AFTER UPDATE OF ADAT_OSZLOP ON CEL_TABLA
FOR EACH ROW
BEGIN
    INSERT INTO NAPLO_TABLA(ID,REGI_ERTEK,UJ_ERTEK)
    VALUES(:NEW.ID,:OLD.ADAT_OSZLOP,:NEW.ADAT_OSZLOP);
END;
/
```
BEFORE/AFTER + INSERT/UPDATE/DELETE; FOR EACH ROW sortrigger, nélküle utasítástrigger. :OLD régi, :NEW új érték; BEFORE INSERT/UPDATE sortrigger módosíthatja :NEW mezőt. INSERTING, UPDATING, DELETING a kiváltó esemény felismerésére. A NULL-változást külön kezeld (az egyszerű <> nem elég nullable mezőnél). Normál triggerben nincs COMMIT.

Új teljes példa:
```sql
CREATE TABLE tartomany_naplo(
    muszer_id NUMBER,regi NUMBER,uj NUMBER,
    idopont DATE DEFAULT SYSDATE
);
CREATE OR REPLACE TRIGGER trg_tartomany_naplo
AFTER UPDATE OF tartomany ON muszer FOR EACH ROW
BEGIN
    IF :OLD.tartomany<>:NEW.tartomany THEN
        INSERT INTO tartomany_naplo(muszer_id,regi,uj)
        VALUES(:NEW.id,:OLD.tartomany,:NEW.tartomany);
    END IF;
END;
/
SAVEPOINT trigger_teszt;
UPDATE muszer SET tartomany=65 WHERE id=101;
SELECT * FROM tartomany_naplo;
ROLLBACK TO trigger_teszt;
```
Tartomány NOT NULL, ezért <> elegendő. ORA-04091 mutating table: a sortrigger ne kérdezze vissza saját módosított tábláját; a :NEW/:OLD mezőket használd, vagy külön statement szinten tervezz.

## „Indexet hozz létre”, „gyorsítsd a keresést”
```sql
CREATE INDEX INDEX_NEV ON TABLA_NEV(OSZLOP_NEV);
CREATE INDEX idx_meres_muszer_datum ON meres(muszer_id,meres_datum);
```
Többoszlopos index oszlopsorrendje fontos. UNIQUE INDEX csak akkor, ha valóban egyediség kell. PK/UNIQUE megszorítást támogató index gyakran automatikusan létrejön. Index nem garantálja a lekérdezés sorrendjét. Ellenőrzés: SELECT index_name,table_name FROM user_indexes; EXPLAIN PLAN FOR SELECT …; SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY); a terv környezettől függ.

## „Csak olvasható nézet”, „ne lehessen a szűrőt megsérteni”
```sql
CREATE OR REPLACE VIEW vw_aktiv_muszer AS
SELECT id,sorozatszam,allapot FROM muszer WHERE allapot='UZEMEL'
WITH CHECK OPTION;
CREATE OR REPLACE VIEW vw_labor_olvasas AS
SELECT id,sorozatszam FROM muszer WITH READ ONLY;
```
CHECK OPTION: módosítható nézeten keresztül nem enged olyan változást, amely a WHERE feltételt megsérti. READ ONLY: nem módosítható.

## „Materializált nézet”, „tárolja a lekérdezés eredményét”
SYSTEM-ként CREATE MATERIALIZED VIEW jog szükséges lehet, továbbá tárhelykvóta.
```sql
CREATE MATERIALIZED VIEW mv_labor_db
BUILD IMMEDIATE REFRESH COMPLETE ON DEMAND AS
SELECT allomas_id,COUNT(*) AS darab FROM muszer GROUP BY allomas_id;
BEGIN DBMS_MVIEW.REFRESH('MV_LABOR_DB','C'); END;
/
```
A normál VIEW a lekérdezést tárolja, az MV az eredményt is. COMPLETE teljes újraszámítás, FAST csak megfelelő feltételekkel. ON DEMAND kézzel vagy ütemezve frissül. Oracle XE-képességet és jogot ellenőrizd.

## „Ideiglenes tábla”, „commit után automatikusan ürüljön”
```sql
CREATE GLOBAL TEMPORARY TABLE TEMP_TABLA(ID NUMBER,ERTEK NUMBER)
ON COMMIT DELETE ROWS;
```
DELETE ROWS: tranzakció végén ürül, PRESERVE ROWS: munkamenet végén. A tábla definíciója megmarad, adatai sessionenként elkülönülnek.
```sql
CREATE GLOBAL TEMPORARY TABLE temp_labor(id NUMBER,ertek NUMBER)
ON COMMIT DELETE ROWS;
INSERT INTO temp_labor SELECT id,ertek FROM meres;
SELECT COUNT(*) FROM temp_labor;
COMMIT;
SELECT COUNT(*) FROM temp_labor;
```
Első darab 5, második 0 az initben. DDL-t ne tegyél a rollbackkel védett DML közé.

## „Nagy szöveg vagy bináris adat”
CLOB nagy szöveges tartalom, BLOB bináris, BFILE külső csak olvasható fájl. DBMS_LOB.GETLENGTH, SUBSTR, APPEND. SQL VARCHAR2 4000 bájt, PL/SQL 32767 bájt 11g-ben; hosszú tartalomra LOB.
```sql
CREATE TABLE labor_jegyzet(id NUMBER PRIMARY KEY,leiras CLOB);
INSERT INTO labor_jegyzet VALUES(1,TO_CLOB('Kalibracio elvegezve'));
SELECT DBMS_LOB.GETLENGTH(leiras) FROM labor_jegyzet WHERE id=1;
```

## Újrafuttatás
Job újralétrehozása előtt ellenőrizd USER_SCHEDULER_JOBS; meglévő jobot állíts le vagy módosítsd, csak saját eldobható jobot törölj. A CREATE INDEX/GTT/MV nem OR REPLACE. [Részletes útmutató](UJRAFUTTATAS.md).
