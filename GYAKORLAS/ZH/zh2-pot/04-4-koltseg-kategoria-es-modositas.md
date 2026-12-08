# 4. Költség, kategória és módosítás

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A privát pótdíj a törzsben él. Az első rutin minden bérléshez egyszer számolja hozzá. A kategorizálás két OUT értéket ad, a darab és átlag alapján, az előírt CASE sorrendben. A harmadik rutin egy autó bérléseit módosítja és kimeneti üzenetet állít be.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
CREATE OR REPLACE PACKAGE <nev> AS
  PROCEDURE <eljaras>;
END;
/
CREATE OR REPLACE PACKAGE BODY <nev> AS
  PROCEDURE <eljaras> IS
  BEGIN
    NULL;
  END;
END;
/
```

A fejlécben szerepelnek a nyilvános alprogramok aláírásai. A megvalósítás a törzsbe kerül, ugyanazokkal a paraméternevekkel és típusokkal. Privát változó a törzs deklarációjába, az első használatkor végzendő értékadás a törzs legvégén lévő BEGIN részbe kerül.

**Önellenőrzés.** Próbálj üres, egyetlen és több bérléses ügyfelet. A díjemelés előtt és után ugyanazon autó sorait hasonlítsd össze. Másik autó díja maradjon meg.

[Részletesen: Csomag és inicializálás](../../../TEMAK/PROGRAM/README.md#lepes-4) · [Értelmezési példa: „Adja vissza”, „adja át” és „írja ki”](../../../TEMAK/PROGRAM/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen a csomagban egy közös alapérték.”

1. A fejléc alapján írj fel egy megengedett külső hívást. A csak belülről használt változót a törzsben deklaráld.
2. Az inicializálás kerüljön arra az útra, amely egyszer fut a csomag példányosításakor. Minden normál művelet saját alprogramba kerüljön.
3. Hívd meg kétszer ugyanabban a kapcsolatban, majd új kapcsolatban is. A munkamenetek csomagállapota elkülönül.

**Hasonló művelet korábbi lapon:** [PROBA2 / 4. Csomag és három művelet](../proba2/04-4-csomag-es-harom-muvelet.md) · [ZH2 / 4. Óradíjkezelő csomag](../zh2/04-4-oradijkezelo-csomag.md).

---

[← 3. Asszociatív tömb és OUT szöveg](03-3-asszociativ-tomb-es-out-szoveg.md) · [Következő → Próba ZH3 · összetett adatbázis-műveletek](../proba3.md) · projektek és részvételek](../zh2/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
