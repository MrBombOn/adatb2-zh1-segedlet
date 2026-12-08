# 8 · Két opcionális szűrő dinamikus SQL-ben, saját típuslistával

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · Előtte [próbaadat](trigger.md) és [hibacsomag](naplo.md).

A kliens állapotot, alsó időkorlátot, mindkettőt vagy egyiket sem adhatja meg. A kimenet több sor. Először definiáld egy találat SQL-típusát, majd a találatok táblatípusát. A konstruktorban az értékek sorrendje a típus mezősorrendje.

~~~sql
CREATE TYPE eg_sor AS OBJECT (
  id NUMBER, muszer VARCHAR2(24), allapot VARCHAR2(12), perc NUMBER
);
/
CREATE TYPE eg_lista AS TABLE OF eg_sor;
/
CREATE OR REPLACE FUNCTION eg_keres (
  p_allapot VARCHAR2 DEFAULT NULL, p_min NUMBER DEFAULT NULL
) RETURN eg_lista AS
  v_sql VARCHAR2(4000) :=
    'SELECT eg_sor(e.id,m.jel,e.allapot,e.ido_perc) ' ||
    'FROM eg_meres e JOIN eg_muszer m ON m.id=e.muszer_id WHERE 1=1';
  v_lista eg_lista;
  v_adat VARCHAR2(1000);
BEGIN
  IF p_allapot IS NOT NULL THEN v_sql := v_sql || ' AND e.allapot = :a'; END IF;
  IF p_min IS NOT NULL THEN v_sql := v_sql || ' AND e.ido_perc > :b'; END IF;

  IF p_allapot IS NOT NULL AND p_min IS NOT NULL THEN
    EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista USING p_allapot,p_min;
  ELSIF p_allapot IS NOT NULL THEN
    EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista USING p_allapot;
  ELSIF p_min IS NOT NULL THEN
    EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista USING p_min;
  ELSE
    EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista;
  END IF;
  RETURN v_lista;
EXCEPTION
  WHEN OTHERS THEN
    v_adat := 'allapot=' || NVL(SUBSTR(p_allapot,1,100),'NULL')
           || ',min=' || NVL(TO_CHAR(p_min),'NULL');
    DBMS_OUTPUT.PUT_LINE('eg_keres ' || v_adat || ' ' || SQLERRM);
    eg_hibak.ir('eg_keres',v_adat,SQLERRM);
    RAISE;
END;
/
SELECT * FROM TABLE(eg_keres(NULL,NULL)) ORDER BY id;
SELECT * FROM TABLE(eg_keres('KESZ',NULL));
SELECT * FROM TABLE(eg_keres(NULL,12));
SELECT * FROM TABLE(eg_keres('NYITOTT',12));
~~~

A változatlan próbaadatokon rendre **2, 1, 1, 0 sor**. Az utolsó azért üres, mert a nyitott mérés pontosan 12 perces, és a feltétel szigorúan nagyobbat kér. A WHERE 1=1 után minden további rész AND-del kezdődhet. Az SQL szövegébe csak saját, állandó feltételrész kerül. A tényleges értékeket pozíció szerint a USING adja át. A belső SELECT szöveg végére nem kerül pontosvessző. Az EXECUTE IMMEDIATE PL/SQL-utasítás végére kerül. [Oracle 11g dinamikus SQL](https://docs.oracle.com/cd/E11882_01/appdev.112/e25519/dynamic.htm)

---

**Ellenőrzés a továbblépés előtt.** A négy szűrés eredménye sorrendben 2, 1, 1 és 0 sor.

[← 7 · Módosítás közös zárral, kétféle naplóval](modositas.md) · [Következő → 9 · Lejárt tételek állapotváltása és kézi teszt](idozites.md) · [Elakadtam](../../HIBAKERESO/README.md)
