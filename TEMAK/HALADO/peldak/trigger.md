# 2 · Azonosító, auditmezők és próbabetöltés

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · Előtte futtasd a [táblákat](../../TABLA/peldak/kulcs.md).

**Miből ismered fel?** A gyermek beszúrásában kész szám hivatkozik a szülőre, de a szülő INSERT oszloplistájából hiányzik az ID. A szülő első generált kulcsának és a hivatkozásnak egyeznie kell. A szekvencia értéke ROLLBACK után is elfogy. Próba kedvéért se kérj NEXTVAL-t a betöltés előtt.

~~~sql
CREATE SEQUENCE eg_muszer_seq START WITH 41 INCREMENT BY 1;
CREATE SEQUENCE eg_meres_seq START WITH 71 INCREMENT BY 1;

CREATE OR REPLACE TRIGGER eg_muszer_bi
BEFORE INSERT ON eg_muszer FOR EACH ROW
BEGIN
  IF :NEW.id IS NULL THEN
    :NEW.id := eg_muszer_seq.NEXTVAL;
  END IF;
END;
/
ALTER TABLE eg_meres ADD (
  letrehozva TIMESTAMP, valtozott TIMESTAMP, os_nev VARCHAR2(128),
  muvelet CHAR(1), verzio NUMBER
);
ALTER TABLE eg_meres ADD CONSTRAINT ck_eg_meres_muv
  CHECK (muvelet IN ('I','U','D'));

CREATE OR REPLACE TRIGGER eg_meres_biu
BEFORE INSERT OR UPDATE ON eg_meres FOR EACH ROW
BEGIN
  IF INSERTING THEN
    IF :NEW.id IS NULL THEN
      :NEW.id := eg_meres_seq.NEXTVAL;
    END IF;
    :NEW.letrehozva := SYSTIMESTAMP;
    :NEW.verzio := 1;
    :NEW.muvelet := 'I';
  ELSE
    :NEW.letrehozva := :OLD.letrehozva;
    :NEW.verzio := :OLD.verzio + 1;
    :NEW.muvelet := 'U';
  END IF;
  :NEW.valtozott := SYSTIMESTAMP;
  :NEW.os_nev := SYS_CONTEXT('USERENV','OS_USER');
END;
/
~~~

A BEFORE és a FOR EACH ROW együtt teszi lehetővé az új sor mezőinek kitöltését. OS_USER az operációs rendszer felhasználója. DELETE után a sor eltűnik, ezért tartós törlési előzményhez külön történeti táblába kell menteni az :OLD értékeket.

~~~sql
INSERT INTO eg_muszer (jel,sav) VALUES ('OPT-01','V');
INSERT INTO eg_muszer (jel,sav) VALUES ('OPT-02','V');
INSERT INTO eg_meres (muszer_id,cim,ido_perc,hatarido)
VALUES (41,'Hold',12,TRUNC(SYSDATE)-1);
INSERT INTO eg_meres (muszer_id,cim,ido_perc,allapot,hatarido)
VALUES (41,'Mars',18,'KESZ',TRUNC(SYSDATE)+1);
COMMIT;
SELECT id, muszer_id, muvelet, verzio FROM eg_meres ORDER BY id;
~~~

Tiszta induláskor a két mérés 71 és 72, mindkettőn I és 1 szerepel. A következő próbában az első sor U és 2 lesz. A végén állítsd vissza az adatokat a többi példához.

~~~sql
SAVEPOINT proba;
UPDATE eg_meres SET ido_perc = 15 WHERE id = 71;
SELECT muvelet, verzio, os_nev FROM eg_meres WHERE id = 71;
ROLLBACK TO proba;
~~~

---

**Ellenőrzés a továbblépés előtt.** A két mérés azonosítója 71 és 72. Az auditpróbát visszagörgetted.

[← ALTER TABLE · Mit írhatsz az utasítás után?](../../TABLA/peldak/alter.md) · [Következő → 3 · Üres szülősor, részletek, csoportösszeg és sorszám](../../LEKERDEZES/peldak/nezet.md) · [Elakadtam](../../HIBAKERESO/README.md)
