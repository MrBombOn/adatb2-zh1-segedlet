# 13 – Kiegészítő témák: NoSQL, MongoDB, XML

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/13.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.
[Vissza](README.md)

Az Oracle-től eltérő témák a félév végi tananyagban is megjelennek; az ismert SQL/PLSQL feladatsorokhoz képest alacsonyabb prioritású kiegészítés. A következő példák külön MongoDB-környezetet vagy Oracle XMLType támogatást igényelnek.

## „Dokumentum tárolása”, „MongoDB kollekció”
Relációs SQL: tábla, sor, oszlop, FK. Dokumentum-adatbázis: kollekció, dokumentum, beágyazott mezők, BSON. A JSON-szerű dokumentum nem feltétlenül egyforma szerkezetű. Az _id egyedi azonosító. A MongoDB parancsokat nem Oracle SQL Window-ban kell futtatni.

Általános: db.KOLLEKCIO.insertOne({MEZO:ertek}); db.KOLLEKCIO.find({MEZO:ertek}); db.KOLLEKCIO.updateOne({SZURO_MEZO:ertek},{$set:{MODOSITOTT_MEZO:uj_ertek}}); db.KOLLEKCIO.deleteOne({MEZO:ertek}); az üres szűrő minden dokumentumot érinthet.

Új példa, külön MongoDB shell:
```javascript
use kutatolabor
db.muszerek.insertMany([
  { _id: 101, sorozat: "LAB-A", tartomany: 60, allapot: "UZEMEL" },
  { _id: 102, sorozat: "LAB-B", tartomany: 25, allapot: "UZEMEL" }
])
db.muszerek.find({ tartomany: { $gt: 30 } }, { sorozat: 1, _id: 0 })
db.muszerek.updateOne({ _id: 101 }, { $set: { allapot: "VIZSGALAT" } })
db.muszerek.aggregate([{ $group: { _id: "$allapot", db: { $sum: 1 } } }])
```
$gt nagyobb, $gte legalább, $lt kisebb, $lte legfeljebb, $in lista; $match szűr, $group aggregál, $sort rendez. SQL JOIN-hoz hasonlítható $lookup; dokumentum-adatmodellnél a beágyazás és hivatkozás között a hozzáférési minták szerint döntünk. Duplicate key hiba esetén _id már létezik; ne töröld más környezet adatait.

## „XML dokumentum tárolása”, „XML-ből oszlopokra bontás”
Általános:
```sql
CREATE TABLE XML_TABLA(id NUMBER PRIMARY KEY,adat XMLTYPE);
SELECT x.ATTRIBUTUM FROM XML_TABLA t,
XMLTABLE('/gyoker/elem' PASSING t.adat
    COLUMNS ATTRIBUTUM VARCHAR2(100) PATH 'mezo') x;
```
XMLType strukturált XML tárolása; XMLTABLE sorokra/oszlopokra bont; XPath az XML útvonala. XML esetén a nagybetűk számítanak.

Új teljes példa:
```sql
CREATE TABLE labor_xml(id NUMBER PRIMARY KEY,adat XMLTYPE);
INSERT INTO labor_xml VALUES(1,XMLTYPE(
    '<labor><muszer><nev>Sensor A</nev><ertek>12</ertek></muszer></labor>'));
SELECT x.nev,x.ertek FROM labor_xml t,
    XMLTABLE('/labor/muszer' PASSING t.adat
       COLUMNS nev VARCHAR2(100) PATH 'nev',
               ertek NUMBER PATH 'ertek') x;
```
Elvárt Sensor A, 12. Hibás XML esetén ORA-31011 vagy XML parsing hiba: ellenőrizd a lezáró tageket, escape-elést és az útvonalat. A MongoDB és XML példákat külön környezetben kell kipróbálni; nem részei a közös Oracle initnek.

## Újrafuttatás
A MongoDB rögzített _id beszúrása újra duplikációt okozhat; az XML táblát ne hozd létre ismét, ha már létezik. [Részletes útmutató](UJRAFUTTATAS.md).
