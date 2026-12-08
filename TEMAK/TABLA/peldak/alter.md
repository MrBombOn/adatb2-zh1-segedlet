# ALTER TABLE · Mit írhatsz az utasítás után?

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · [Az egyszerű PK és FK teljes példája](kulcs.md)

Az alábbi külön kísérlet üres, saját táblákkal indul. Futtasd sorban. A tárhely-, partíció- és egyéb adminisztrációs ágak teljes nyelvtana az [Oracle 11g ALTER TABLE referenciában](https://docs.oracle.com/cd/E11882_01/server.112/e41084/statements_3001.htm) található.

### Két oszlop együtt azonosít

~~~sql
CREATE TABLE eg_polc (terem NUMBER, hely NUMBER);
ALTER TABLE eg_polc ADD CONSTRAINT pk_eg_polc PRIMARY KEY (terem, hely);
CREATE TABLE eg_doboz (id NUMBER PRIMARY KEY, terem NUMBER, hely NUMBER);
ALTER TABLE eg_doboz ADD CONSTRAINT fk_eg_doboz_polc
  FOREIGN KEY (terem, hely) REFERENCES eg_polc (terem, hely)
  ON DELETE SET NULL;
~~~

Az első gyermekoszlop az első szülőoszlophoz tartozik. Egyetlen FK vizsgálja a párt. A SET NULL miatt szülőtörléskor mindkét érték kiürül, ezért itt mindkét oszlop megenged NULL-t. Az alapértelmezés megakadályozza a hivatkozott szülő törlését. Ha a gyermeknek is törlődnie kell, a következő két utasítás cseréli le a szabályt.

~~~sql
ALTER TABLE eg_doboz DROP CONSTRAINT fk_eg_doboz_polc;
ALTER TABLE eg_doboz ADD CONSTRAINT fk_eg_doboz_polc
  FOREIGN KEY (terem, hely) REFERENCES eg_polc (terem, hely)
  ON DELETE CASCADE;
~~~

### Oszlop, alapérték és kötelezőség

~~~sql
ALTER TABLE eg_doboz ADD (szin VARCHAR2(12 CHAR) DEFAULT 'KEK');
ALTER TABLE eg_doboz MODIFY (szin VARCHAR2(24 CHAR));
ALTER TABLE eg_doboz MODIFY (szin CONSTRAINT nn_eg_doboz_szin NOT NULL);
ALTER TABLE eg_doboz MODIFY (szin DEFAULT 'ZOLD');
ALTER TABLE eg_doboz RENAME COLUMN szin TO jeloles;
ALTER TABLE eg_doboz ADD CONSTRAINT ck_eg_doboz_jel
  CHECK (jeloles IN ('KEK','ZOLD'));
ALTER TABLE eg_doboz RENAME CONSTRAINT ck_eg_doboz_jel TO ck_eg_doboz_szin;
ALTER TABLE eg_doboz DISABLE CONSTRAINT ck_eg_doboz_szin;
ALTER TABLE eg_doboz ENABLE VALIDATE CONSTRAINT ck_eg_doboz_szin;
~~~

Új DEFAULT a későbbi, oszlopot kihagyó beszúrásokat érinti. Már feltöltött oszlopnál a NOT NULL előtt keresd meg a hiányzó értékeket. Az ENABLE VALIDATE a régi adatokat is ellenőrzi. Az ENABLE NOVALIDATE az új módosításokra érvényesít, korábbi adathibákat hagyhat a táblában.

### Eltávolítás a saját kísérleti táblából

~~~sql
ALTER TABLE eg_doboz DROP CONSTRAINT ck_eg_doboz_szin;
ALTER TABLE eg_doboz MODIFY (jeloles NULL);
ALTER TABLE eg_doboz DROP COLUMN jeloles;
~~~

A DROP COLUMN az oszlop adatait is eltávolítja. Az Oracle DDL implicit véglegesítést okoz. A gyakorló DDL-t külön munkamenetben futtasd a visszagörgetendő DML-próbáktól.

### Két független szülő egy gyermekhez

A csillagtérkép egy kiadása egy vetületet és egy nyelvet választ. A vetület azonosítója és a nyelv kódja két külön szülőtáblában él. Itt két önálló kapcsolatot ellenőrzünk. A gyermek saját elsődleges kulcsa ettől függetlenül a kiadás sorszáma.

~~~sql
CREATE TABLE eg_vetulet (id NUMBER PRIMARY KEY);
CREATE TABLE eg_nyelv (kod CHAR(2) PRIMARY KEY);
CREATE TABLE eg_kiadas (
  id NUMBER PRIMARY KEY, vetulet_id NUMBER NOT NULL, nyelv CHAR(2) NOT NULL
);
ALTER TABLE eg_kiadas ADD CONSTRAINT fk_eg_kiadas_vetulet
  FOREIGN KEY (vetulet_id) REFERENCES eg_vetulet (id);
ALTER TABLE eg_kiadas ADD CONSTRAINT fk_eg_kiadas_nyelv
  FOREIGN KEY (nyelv) REFERENCES eg_nyelv (kod);
INSERT INTO eg_vetulet (id) VALUES (9);
INSERT INTO eg_nyelv (kod) VALUES ('HU');
INSERT INTO eg_kiadas (id,vetulet_id,nyelv) VALUES (1,9,'HU');
SELECT id,vetulet_id,nyelv FROM eg_kiadas;
~~~

Egy sort kapsz: 1, 9, HU. Ha a 9 helyére 10 kerülne egy új kiadás beszúrásakor, a vetületre mutató FK utasítaná el a sort. A már létező HU nyelv önmagában kevés a sikeres beszúráshoz.

---

**Ellenőrzés a továbblépés előtt.** A külön kiadáspéldában mindkét szülőhöz érvényes a kapcsolat.

[← „Adj hozzá…” · oszlopot, szabályt, sort vagy értéket?](../../ADAT/peldak/hozzaadas.md) · [Következő → 2 · Azonosító, auditmezők és próbabetöltés](../../HALADO/peldak/trigger.md) · [Elakadtam](../../HIBAKERESO/README.md)
