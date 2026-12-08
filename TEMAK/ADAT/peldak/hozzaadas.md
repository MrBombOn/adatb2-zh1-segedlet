# „Adj hozzá…” · oszlopot, szabályt, sort vagy értéket?

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

| Mi változik a művelet után? | Utasítás | Hová kerül az új rész? |
|---|---|---|
| Új táblát látsz | CREATE TABLE | A táblanév után zárójelben az oszlopdefiníciók |
| Több oszlopa lesz ugyanannak a táblának | ALTER TABLE … ADD | Az ADD után új oszlopnév és típus |
| A meglévő oszlop hosszát, kötelezőségét vagy alapértékét állítod | ALTER TABLE … MODIFY | A MODIFY után a meglévő oszlop neve és az új tulajdonság |
| Új kapcsolat vagy szabály lesz érvényes | ALTER TABLE … ADD CONSTRAINT | A választott szabálynév után PRIMARY KEY, FOREIGN KEY, UNIQUE vagy CHECK |
| Eggyel több sora lesz | INSERT INTO | Az oszloplistával azonos sorrendű VALUES lista |
| Meglévő sorban változik egy érték | UPDATE … SET | A SET után oszlop és kifejezés, a WHERE után az érintett sorok feltétele |

### Egy teljes minipélda, üres gyakorlósémában

~~~sql
CREATE TABLE eg_fuzet (
  id NUMBER CONSTRAINT pk_eg_fuzet PRIMARY KEY,
  nev VARCHAR2(20 CHAR) NOT NULL
);
INSERT INTO eg_fuzet (id,nev) VALUES (1,'Ejszakai naplo');
ALTER TABLE eg_fuzet ADD (oldal NUMBER(4), jel CHAR(1) DEFAULT 'N');
UPDATE eg_fuzet SET oldal = 24 WHERE id = 1;
ALTER TABLE eg_fuzet MODIFY (oldal CONSTRAINT nn_eg_fuzet_oldal NOT NULL);
ALTER TABLE eg_fuzet ADD CONSTRAINT ck_eg_fuzet_oldal CHECK (oldal > 0);
ALTER TABLE eg_fuzet MODIFY (nev VARCHAR2(60 CHAR));
INSERT INTO eg_fuzet (id,nev,oldal) VALUES (2,'Nyari egbolt',32);
SELECT id,nev,oldal,jel FROM eg_fuzet ORDER BY id;
~~~

1. A CREATE-ben az oszlopokat vessző választja el, az utolsó után rögtön zárójel jön.
2. Az első INSERT létrehoz egy sort. A két új oszlop ezt a sort is érinti. OLDAL kezdetben NULL. A feltöltés ezért megelőzi a NOT NULL beállítását.
3. A CHECK minden megadott oldalszámot pozitívra korlátoz. A második INSERT a JEL oszlopot kihagyja, így az alapérték érvényesül. Oracle 11g-ben a kifejezetten megadott NULL nem kéri az alapértéket.
4. A SELECT két sort ad, 24 és 32 oldallal, mindkettőn N jellel. A DDL implicit véglegesít. A példa újbóli CREATE-je már létező táblán ORA-00955-öt ad. Olvasd ki az állapotot, mielőtt újrakezded.

**További esetek.** Többsoros másolásnál az INSERT oszloplistája után SELECT kerül. Oracle 11g-ben több külön VALUES sorhoz INSERT ALL használható. Ha kulcs alapján csak a hiányzó sort kell hozzáadni, használd a [MERGE példát](archiv.md). Átnevezés, eldobás, összetett kulcs és szülőtörlési viselkedés az [ALTER műveleteknél](../../TABLA/peldak/alter.md) található.

~~~sql
INSERT ALL
  INTO eg_fuzet (id,nev,oldal) VALUES (3,'Teli egbolt',15)
  INTO eg_fuzet (id,nev,oldal) VALUES (4,'Tavaszi egbolt',16)
SELECT 1 FROM dual;
SELECT COUNT(*) AS darab FROM eg_fuzet;
~~~

Az első blokk után ez a próba 4 sort eredményez. Ha ugyanezek a kulcsok már szerepelnek, az egyediségi szabály jelzi az ütközést.

---

**Ellenőrzés a továbblépés előtt.** A külön füzetpéldában a többsoros beszúrás után négy sort látsz.

[← 1 · A rajztól a működő idegen kulcsig](../../TABLA/peldak/kulcs.md) · [Következő → ALTER TABLE · Mit írhatsz az utasítás után?](../../TABLA/peldak/alter.md) · [Elakadtam](../../HIBAKERESO/README.md)
