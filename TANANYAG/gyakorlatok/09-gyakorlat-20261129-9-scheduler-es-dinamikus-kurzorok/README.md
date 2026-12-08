# Gyakorlat-20261129 (9) · Scheduler és dinamikus kurzorok

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Hasonlítsd össze a natív REF CURSOR, az EXECUTE IMMEDIATE és a DBMS_SQL életciklusát. A DBMS_SQL.DEFINE_COLUMN az eredmény helyét és típusát készíti elő, a COLUMN_VALUE a FETCH után olvassa ki az adott oszlopot. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#dinamikus)

- [00_sys.sql](00-sys-sql.md)
- [01_sys_grant.sql](01-sys-grant-sql.md)
- [02_job.sql](02-job-sql.md)
- [03_dog_manager_cursor.sql](03-dog-manager-cursor-sql.md)
- [04_dog_manager_dbms_sql.sql](04-dog-manager-dbms-sql-sql.md)
- [05_dog_manager_execute_immediate.sql](05-dog-manager-execute-immediate-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../../../GYAKORLAS/ZH/proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).

## Dinamikusan megnyitott kurzort hogyan zárok le?

~~~sql
DECLARE
  c SYS_REFCURSOR;
  n NUMBER;
BEGIN
  OPEN c FOR 'SELECT :a FROM dual' USING 8;
  FETCH c INTO n;
  CLOSE c;
  DBMS_OUTPUT.PUT_LINE(n);
EXCEPTION
  WHEN OTHERS THEN
    IF c%ISOPEN THEN CLOSE c; END IF;
    RAISE;
END;
/
~~~

8 a várt érték. Több sornál a FETCH ciklusba kerül. A kurzor bezárása siker és kivétel esetén is fontos.

---

[← 13_pkg_dog_owner.pck · olvasási útmutató](../08-gyakorlat-20261129-8-kulcsgeneralas-naplozas-es-kivetelek/13-pkg-dog-owner-pck.md) · [Következő → 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/kereso.md)
