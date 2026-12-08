# 7 · Módosítás közös zárral, kétféle naplóval

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · Előfeltétel a [próbaadat](trigger.md) és a [hibacsomag](naplo.md).

Az üres segédtábla is zárolható. Minden együttműködő módosító ugyanazt a zárat kéri el az első műveletként. A zár a hívó COMMIT vagy ROLLBACK parancsáig él. A sikernapló és az adatváltozás közös tranzakcióban marad. A hibanapló saját tranzakcióban él.

~~~sql
CREATE TABLE eg_kapu (jel NUMBER);
CREATE TABLE eg_hivas (
  mikor TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,
  rutin VARCHAR2(80) NOT NULL, adat VARCHAR2(1000) NOT NULL,
  eredmeny VARCHAR2(12) NOT NULL
);
CREATE OR REPLACE PACKAGE eg_terv AS
  PROCEDURE atir(p_id NUMBER,p_muszer NUMBER,p_perc NUMBER);
END;
/
CREATE OR REPLACE PACKAGE BODY eg_terv AS
  PROCEDURE atir(p_id NUMBER,p_muszer NUMBER,p_perc NUMBER) IS
    v_db NUMBER;
    v_hely VARCHAR2(40) := 'zar';
    v_adat VARCHAR2(1000) := 'id=' || NVL(TO_CHAR(p_id),'NULL')
      || ',muszer=' || NVL(TO_CHAR(p_muszer),'NULL')
      || ',perc=' || NVL(TO_CHAR(p_perc),'NULL');
    PROCEDURE jelent(p_hiba VARCHAR2) IS
    BEGIN
      eg_hibak.ir('eg_terv.atir/' || v_hely,v_adat,p_hiba);
      DBMS_OUTPUT.PUT_LINE('eg_terv.atir/' || v_hely || ' ' || v_adat || ' ' || p_hiba);
    END;
  BEGIN
    SAVEPOINT eg_atir_eleje;
    LOCK TABLE eg_kapu IN EXCLUSIVE MODE NOWAIT;
    v_hely := 'meres';
    SELECT COUNT(*) INTO v_db FROM eg_meres WHERE id = p_id;
    IF v_db = 0 THEN RAISE_APPLICATION_ERROR(-20111,'Ismeretlen meres'); END IF;
    v_hely := 'muszer';
    SELECT COUNT(*) INTO v_db FROM eg_muszer WHERE id = p_muszer;
    IF v_db = 0 THEN RAISE_APPLICATION_ERROR(-20112,'Ismeretlen muszer'); END IF;
    v_hely := 'idotartam';
    IF p_perc IS NULL OR p_perc <= 0 THEN
      RAISE_APPLICATION_ERROR(-20113,'Pozitiv idotartam szukseges');
    END IF;
    v_hely := 'atiras';
    UPDATE eg_meres SET muszer_id = p_muszer, ido_perc = p_perc WHERE id = p_id;
    IF SQL%ROWCOUNT <> 1 THEN RAISE_APPLICATION_ERROR(-20111,'Eltunt meres'); END IF;
    v_hely := 'sikernaplo';
    INSERT INTO eg_hivas (rutin,adat,eredmeny) VALUES ('eg_terv.atir',v_adat,'OK');
  EXCEPTION
    WHEN eg_hibak.nincs_meres OR eg_hibak.nincs_muszer OR eg_hibak.rossz_ido THEN
      ROLLBACK TO eg_atir_eleje;
      jelent(SQLERRM);
      RAISE;
    WHEN OTHERS THEN
      ROLLBACK TO eg_atir_eleje;
      jelent(SQLERRM);
      RAISE_APPLICATION_ERROR(-20119,'A modositas sikertelen: ' || v_hely);
  END;
END;
/
~~~

### Siker és hiba külön próbája

~~~sql
BEGIN
  eg_terv.atir(71,42,21);
END;
/
SELECT id,muszer_id,ido_perc FROM eg_meres WHERE id=71;
SELECT rutin,adat,eredmeny FROM eg_hivas;
ROLLBACK;

BEGIN
  eg_terv.atir(71,42,NULL);
EXCEPTION
  WHEN eg_hibak.rossz_ido THEN DBMS_OUTPUT.PUT_LINE('Elvart hiba: ' || SQLERRM);
END;
/
SELECT hely,adatok,uzenet FROM eg_hiba ORDER BY id DESC;
~~~

Első futáskor 42 és 21 látszik, a sikerbejegyzés OK. A rollback után visszakapod a 41 és 12 értéket. Másodszor az időtartam ellenőrzésénél áll meg a kód. A NULL külön vizsgálatot igényel, mivel a NULL <= 0 feltétel értéke ismeretlen. Két ablakos zárpróbánál az elsőben futtasd a sikerágat véglegesítés nélkül. A másodikban a NOWAIT azonnal hibát jelez a zárnál. Végül mindkét ablakban zárd le a tranzakciót.

---

**Ellenőrzés a továbblépés előtt.** A sikerág tesztjét visszagörgetted, a hiba helye látható a naplóban.

[← 6 · Saját hiba és a visszagörgetést túlélő napló](naplo.md) · [Következő → 8 · Két opcionális szűrő dinamikus SQL-ben, saját típuslistával](kereso.md) · [Elakadtam](../../HIBAKERESO/README.md)
