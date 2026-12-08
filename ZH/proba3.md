# Próba ZH3 · összetett adatbázis-műveletek

[Az öt feladat részletes döntési és ellenőrzési lépései](zh3-levezetes.md)

[Összes feladatsor](README.md) · [Kezdőlap](../README.md)

- [1. Automatikus kulcsok a betöltés előtt](#feladat-1)
- [2. Közös hibacsomag](#feladat-2)
- [3. Zárolt módosítás és továbbadott hiba](#feladat-3)
- [4. Dinamikus lekérdezés két bemenettel](#feladat-4)
- [5. Ütemezett állapotváltás és kézi próba](#feladat-5)

<a id="feladat-1"></a>

## 1. Automatikus kulcsok a betöltés előtt

**Hogyan indulj el?** Inicializálás után táblánként írd fel az előírt kezdőértéket. A betöltő szkript hivatkozásai ezekre épülnek. Ellenőrizd a CREATE TRIGGER jogosultságot, majd minden trigger fordítási állapotát a betöltés előtt.

**Szintaktikai kapaszkodó**

```sql
START WITH <kezdet> INCREMENT BY <lepes>
BEFORE INSERT ON <tabla> FOR EACH ROW
```

Az első rész a szekvenciáé, a második a triggeré. A triggerben :NEW.<id> az érkező sor kulcsa. A szekvencia NEXTVAL hívása elfogyaszt egy értéket, ezért a kezdőérték próbájához az első beszúrt sort vizsgáld.

**Önellenőrzés.** A szekvencia előzetes fogyasztása eltolja a kulcsokat. A tényleges első beszúrt rekordot és az idegen kulcsokat ellenőrizd.

[Részletesen: Szekvencia és trigger](../HALADO/README.md#lepes-1) · [Értelmezési példa: „A betöltő szkript érintetlenül futtatható legyen”](../HALADO/PELDAK.md#pelda-1)

<a id="feladat-2"></a>

## 2. Közös hibacsomag

**Hogyan indulj el?** Rendelj külön nevet a nem található adat, az érvénytelen érték és az általános alkalmazáshiba kódjához. A hívó programnak ismernie kell ezeket a neveket, ezért gondold át a láthatóságukat.

**Szintaktikai kapaszkodó**

```sql
FOR UPDATE
PRAGMA EXCEPTION_INIT(<nev>, <negativ_kod>);
```

A FOR UPDATE az érintett rekordot kiválasztó SELECT végére kerül. A külön szereplő PRAGMA a deklarációba kerül és hibanevet társít kódhoz. Azonos rekord két munkamenetes módosításával vizsgáld a zárat. A tranzakció lezárása oldja fel.

**Önellenőrzés.** A deklarált név és a kiváltott numerikus kód párját hasonlítsd össze. Két külön ok ne kapja meg véletlenül ugyanazt a kódot.

[Részletesen: Zárolás és hiba](../HALADO/README.md#lepes-2) · [Értelmezési példa: „Más tranzakció ne módosíthassa” és „dobd tovább”](../HALADO/PELDAK.md#pelda-2)

<a id="feladat-3"></a>

## 3. Zárolt módosítás és továbbadott hiba

**Hogyan indulj el?** A célrekord azonosítása és zárolása előzze meg a módosítást. A bemenet érvényességét ellenőrizd. Külön kezeld a hiányt, a hibás üzleti értéket és a váratlan hibát. A naplózáshoz gondolj a paraméterekre és az eljárás nevére.

**Szintaktikai kapaszkodó**

```sql
FOR UPDATE
PRAGMA EXCEPTION_INIT(<nev>, <negativ_kod>);
```

A FOR UPDATE az érintett rekordot kiválasztó SELECT végére kerül. A külön szereplő PRAGMA a deklarációba kerül és hibanevet társít kódhoz. Azonos rekord két munkamenetes módosításával vizsgáld a zárat. A tranzakció lezárása oldja fel.

**Önellenőrzés.** Két külön kapcsolatból ugyanazt a sort próbáld módosítani. Sikertelen validáláskor nézd meg a tárolt értéket és a hívóhoz jutó hibakódot.

[Részletesen: Zárolás és hiba](../HALADO/README.md#lepes-2) · [Értelmezési példa: „Más tranzakció ne módosíthassa” és „dobd tovább”](../HALADO/PELDAK.md#pelda-2)

<a id="feladat-4"></a>

## 4. Dinamikus lekérdezés két bemenettel

**Hogyan indulj el?** Írd fel külön a szűrő szöveges és számszerű paraméterét, valamint a kimeneti mezők sorrendjét. A szövegben kötési helyeket használj. A beolvasott sor után csak sikeres FETCH esetén írj kimenetet.

**Szintaktikai kapaszkodó**

```sql
OPEN <kurzor> FOR <sql_szoveg> USING <ertekek>;
FETCH <kurzor> INTO <valtozok>;
```

A szövegben :1, :2 jelölheti az értékek helyét. A USING sorrendje egyezzen a helyekével. A FETCH célváltozóinak típusa és sorrendje a SELECT oszlopaihoz igazodik. Az utolsó olvasás után ellenőrizd a %NOTFOUND értékét, továbbá zárd le a kurzort siker- és hibaágon.

**Önellenőrzés.** Próbálj aposztrófot tartalmazó értéket és nulla találatot. Ha a megnyitás után hiba keletkezik, a kurzort akkor is zárd.

[Részletesen: Bind és több eredménysor](../HALADO/README.md#lepes-3) · [Értelmezési példa: „Paraméterezve, futás közben”](../HALADO/PELDAK.md#pelda-3)

<a id="feladat-5"></a>

## 5. Ütemezett állapotváltás és kézi próba

**Hogyan indulj el?** Elsőként csak listázd az előírt státuszú, lejárt hozzárendeléssel rendelkező sorokat. A módosító rutin szűrése ugyanezt a halmazt érintse. Ellenőrizd a CREATE JOB jogot, majd készíts külön kézi futtatási próbát.

**Szintaktikai kapaszkodó**

```sql
DBMS_SCHEDULER.CREATE_JOB(...)
DBMS_SCHEDULER.RUN_JOB(...)
```

A job_name a job neve, job_action a futtatandó művelet. Tárolt eljárásnál a job_type értéke STORED_PROCEDURE. Előbb kézi futással ellenőrizd az adatváltozást, majd az ütemezést. A hívások PL/SQL blokkba kerülnek.

**Önellenőrzés.** Legyen lejárt és jövőbeli határidő, valamint más státuszú sor. Jegyezd fel, mely kulcsok változhatnak. A job hibaágát és a futás eredményét is vizsgáld.

[Részletesen: Ütemező](../HALADO/README.md#lepes-4) · [Értelmezési példa: „Ütemezve” és „kézzel is indítható”](../HALADO/PELDAK.md#pelda-4)
