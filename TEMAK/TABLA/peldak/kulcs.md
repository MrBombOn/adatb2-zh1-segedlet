# 1 · A rajztól a működő idegen kulcsig

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · [További ALTER TABLE műveletek](alter.md)

**Egy műszerhez több mérés tartozhat.** A műszer akkor is létezhet, amikor még nincs mérése. A szülő a műszer. A gyermek a mérés, mert minden mérési sorban el kell tárolni, melyik műszer készítette. Ha a diagramon két szülő kapcsolódik ugyanahhoz a gyermekhez, a gyermekben két külön oszlop és két külön FOREIGN KEY kell. Az összetett kulcs ettől eltérő eset, lásd a következő lapot.

### Először az oszlopok

~~~sql
CREATE TABLE eg_muszer (
  id NUMBER,
  jel VARCHAR2(24 CHAR) NOT NULL,
  sav CHAR(1 CHAR) NOT NULL
);
CREATE TABLE eg_meres (
  id NUMBER,
  muszer_id NUMBER NOT NULL,
  cim VARCHAR2(60 CHAR) NOT NULL,
  ido_perc NUMBER(6,2) NOT NULL,
  allapot VARCHAR2(12 CHAR) DEFAULT 'NYITOTT' NOT NULL,
  hatarido DATE NOT NULL,
  megjegyzes VARCHAR2(200 CHAR)
);
~~~

A jel lehet például 'OPT-01'. A sáv egy fix hosszúságú kód, például 'V'. A NUMBER(6,2) összesen hat számjegyet enged, ebből kettő tizedesjegy. A 1234.56 elfér, a 12345.67 nem. Telefonszám, kódszám és vezető nullás jel általában szöveg. A megjegyzés kihagyható. Az Oracle az üres karakterláncot NULL-ként kezeli.

### Kulcsok utólag, futtatási sorrendben

~~~sql
ALTER TABLE eg_muszer ADD CONSTRAINT pk_eg_muszer PRIMARY KEY (id);
ALTER TABLE eg_meres ADD CONSTRAINT pk_eg_meres PRIMARY KEY (id);
ALTER TABLE eg_muszer ADD CONSTRAINT uq_eg_muszer_jel UNIQUE (jel);
ALTER TABLE eg_meres ADD CONSTRAINT fk_eg_meres_muszer
  FOREIGN KEY (muszer_id) REFERENCES eg_muszer (id);
ALTER TABLE eg_meres ADD CONSTRAINT ck_eg_meres_ido CHECK (ido_perc > 0);
ALTER TABLE eg_meres ADD CONSTRAINT ck_eg_meres_cim CHECK (LENGTH(TRIM(cim)) >= 3 AND TRIM(cim) IS NOT NULL);
ALTER TABLE eg_meres ADD CONSTRAINT ck_eg_meres_allapot
  CHECK (allapot IN ('NYITOTT', 'KESZ', 'LEJART'));
~~~

Olvasd balról jobbra az FK utasítást. Az ALTER után a gyermek táblája áll. Az ADD CONSTRAINT után szabadon választott, a sémában egyedi név következik. A FOREIGN KEY zárójelében a gyermek saját oszlopa áll. A REFERENCES után a szülő táblája és annak már létező elsődleges vagy egyedi kulcsa jön. Attól, hogy mindkét oszlop szám, még nincs közöttük kapcsolat. A CHECK önmagában átengedheti a NULL-t, ezért szerepel külön NOT NULL is.

### Ellenőrizd a bekötést

~~~sql
SELECT c.table_name AS gyermek, cc.column_name AS hivatkozo_oszlop,
       p.table_name AS szulo, pc.column_name AS celoszlop
FROM user_constraints c
JOIN user_cons_columns cc ON cc.constraint_name = c.constraint_name
JOIN user_constraints p ON p.constraint_name = c.r_constraint_name
JOIN user_cons_columns pc ON pc.constraint_name = p.constraint_name
                         AND pc.position = cc.position
WHERE c.constraint_type = 'R' AND c.table_name = 'EG_MERES';
~~~

Ebben az egysémás példában egy sort várj: EG_MERES.MUSZER_ID → EG_MUSZER.ID. ORA-02270 esetén vizsgáld meg a célkulcsot. ORA-02291 esetén a beszúrandó gyermekhez hiányzik a szülősor. A következő lapon [szülőt, majd gyermeket szúrunk be](../../HALADO/peldak/trigger.md).

---

**Ellenőrzés a továbblépés előtt.** Az adatszótárban az EG_MERES.MUSZER_ID az EG_MUSZER.ID-re mutat.

[← Mit írhatok az oszlop típusához és a VALUES után?](adattipus.md) · [Következő → „Adj hozzá…” · oszlopot, szabályt, sort vagy értéket?](../../ADAT/peldak/hozzaadas.md) · [Elakadtam](../../HIBAKERESO/README.md)
