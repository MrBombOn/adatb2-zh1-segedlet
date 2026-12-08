# 4. Költség, kategória és módosítás

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A privát pótdíj a törzsben él. Az első rutin minden bérléshez egyszer számolja hozzá. A kategorizálás két OUT értéket ad, a darab és átlag alapján, az előírt CASE sorrendben. A harmadik rutin egy autó bérléseit módosítja és kimeneti üzenetet állít be.

**Szintaktikai kapaszkodó**

```sql
CREATE OR REPLACE PACKAGE <nev> AS
-- külön fordítási egység kezdete:
CREATE OR REPLACE PACKAGE BODY <nev> AS
```

A fejlécben szerepelnek a nyilvános alprogramok aláírásai. A megvalósítás a törzsbe kerül, ugyanazokkal a paraméternevekkel és típusokkal. Privát változó a törzs deklarációjába, az első használatkor végzendő értékadás a törzs legvégén lévő BEGIN részbe kerül.

**Önellenőrzés.** Próbálj üres, egyetlen és több bérléses ügyfelet. A díjemelés előtt és után ugyanazon autó sorait hasonlítsd össze. Másik autó díja maradjon meg.

[Részletesen: Csomag és inicializálás](../../PROGRAM/README.md#lepes-4) · [Értelmezési példa: „Adja vissza”, „adja át” és „írja ki”](../../PROGRAM/PELDAK.md#pelda-1)
