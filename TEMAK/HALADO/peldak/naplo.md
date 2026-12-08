# 6 · Saját hiba és a visszagörgetést túlélő napló

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · [A napló felhasználása módosításkor](modositas.md)

Két tranzakció dolgozik. Az üzleti műveletet a hívó visszavonhatja. A naplózó eljárás külön tranzakciót indít, kizárólag a saját naplósorát véglegesíti. A naplótábla ezért önálló, a hibát okozó sorra nincs idegen kulcsa.

~~~sql
CREATE TABLE eg_hiba (
  id NUMBER PRIMARY KEY, mikor TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,
  hely VARCHAR2(100), adatok VARCHAR2(1000), uzenet VARCHAR2(4000)
);
CREATE SEQUENCE eg_hiba_seq START WITH 1;
CREATE OR REPLACE PACKAGE eg_hibak AS
  nincs_meres EXCEPTION;
  PRAGMA EXCEPTION_INIT(nincs_meres,-20111);
  nincs_muszer EXCEPTION;
  PRAGMA EXCEPTION_INIT(nincs_muszer,-20112);
  rossz_ido EXCEPTION;
  PRAGMA EXCEPTION_INIT(rossz_ido,-20113);
  belso_hiba EXCEPTION;
  PRAGMA EXCEPTION_INIT(belso_hiba,-20119);
  PROCEDURE ir(p_hely VARCHAR2,p_adat VARCHAR2,p_uzenet VARCHAR2);
END;
/
CREATE OR REPLACE PACKAGE BODY eg_hibak AS
  PROCEDURE ir(p_hely VARCHAR2,p_adat VARCHAR2,p_uzenet VARCHAR2) IS
    PRAGMA AUTONOMOUS_TRANSACTION;
  BEGIN
    INSERT INTO eg_hiba (id,hely,adatok,uzenet)
    VALUES (eg_hiba_seq.NEXTVAL,p_hely,p_adat,p_uzenet);
    COMMIT;
  EXCEPTION
    WHEN OTHERS THEN ROLLBACK; RAISE;
  END;
END;
/
BEGIN
  eg_hibak.ir('proba.inditas','mod=teszt','Ellenorzo sor');
END;
/
ROLLBACK;
SELECT id, mikor, hely, adatok, uzenet FROM eg_hiba ORDER BY id;
~~~

Tiszta induláskor az első sor azonosítója 1. A ROLLBACK ellenére látnod kell. Saját hibakódot a -20000 és -20999 közötti tartományból válassz. A PRAGMA nevet rendel a kódhoz, a RAISE_APPLICATION_ERROR kóddal és szöveggel jelzi a hibát. A kivételkezelőben az önálló RAISE az eredeti hibát továbbítja.

---

**Ellenőrzés a továbblépés előtt.** A tesztnapló ROLLBACK után is megvan.

[← Objektum, konstruktor és objektumlista egyben](../../TIPUS/peldak/objektum.md) · [Következő → 7 · Módosítás közös zárral, kétféle naplóval](modositas.md) · [Elakadtam](../../HIBAKERESO/README.md)
