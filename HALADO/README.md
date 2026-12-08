# Trigger, zárolás, dinamikus SQL és job

[Behelyettesítési példák adattípus és szintaktikai hely szerint](../BEHELYETTESITES.md)

[Kezdőlap](../README.md) · [Feladatmondatok](../FELISMERES.md) · [Korábbi feladatsorok](../ZH/README.md)

**Ha ilyesmit olvasol:** Automatikus kulcs; párhuzamos módosítás; futáskor felépített lekérdezés; ütemezés.

Előbb ellenőrizd a függőségeket és a futtató séma jogait. Az adatot módosító rész kipróbálható a job létrehozása előtt.

[Feladatmondatok részletes levezetése és próbák](PELDAK.md)

## Ugrás a szükséges lépéshez

- [Szekvencia és trigger](#lepes-1)
- [Zárolás és hiba](#lepes-2)
- [Bind és több eredménysor](#lepes-3)
- [Ütemező](#lepes-4)

<a id="lepes-1"></a>

## 1. Szekvencia és trigger

```sql
START WITH <kezdet> INCREMENT BY <lepes>
BEFORE INSERT ON <tabla> FOR EACH ROW
```

Az első rész a szekvenciáé, a második a triggeré. A triggerben :NEW.<id> az érkező sor kulcsa. A szekvencia NEXTVAL hívása elfogyaszt egy értéket, ezért a kezdőérték próbájához az első beszúrt sort vizsgáld.

<a id="lepes-2"></a>

## 2. Zárolás és hiba

```sql
FOR UPDATE
PRAGMA EXCEPTION_INIT(<nev>, <negativ_kod>);
```

A FOR UPDATE az érintett rekordot kiválasztó SELECT végére kerül. A külön szereplő PRAGMA a deklarációba kerül és hibanevet társít kódhoz. Azonos rekord két munkamenetes módosításával vizsgáld a zárat. A tranzakció lezárása oldja fel.

<a id="lepes-3"></a>

## 3. Bind és több eredménysor

```sql
OPEN <kurzor> FOR <sql_szoveg> USING <ertekek>;
FETCH <kurzor> INTO <valtozok>;
```

A szövegben :1, :2 jelölheti az értékek helyét. A USING sorrendje egyezzen a helyekével. A FETCH célváltozóinak típusa és sorrendje a SELECT oszlopaihoz igazodik. Az utolsó olvasás után ellenőrizd a %NOTFOUND értékét, továbbá zárd le a kurzort siker- és hibaágon.

<a id="lepes-4"></a>

## 4. Ütemező

```sql
DBMS_SCHEDULER.CREATE_JOB(...)
DBMS_SCHEDULER.RUN_JOB(...)
```

A job_name a job neve, job_action a futtatandó művelet. Tárolt eljárásnál a job_type értéke STORED_PROCEDURE. Előbb kézi futással ellenőrizd az adatváltozást, majd az ütemezést. A hívások PL/SQL blokkba kerülnek.
