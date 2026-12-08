# 4. Csomag és inicializálás

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../peldak/kurzor.md)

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

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen a csomagban egy közös alapérték.”

1. A fejléc alapján írj fel egy megengedett külső hívást. A csak belülről használt változót a törzsben deklaráld.
2. Az inicializálás kerüljön arra az útra, amely egyszer fut a csomag példányosításakor. Minden normál művelet saját alprogramba kerüljön.
3. Hívd meg kétszer ugyanabban a kapcsolatban, majd új kapcsolatban is. A munkamenetek csomagállapota elkülönül.

**Hasonló művelet korábbi lapon:** [PROBA2 / 4. Csomag és három művelet](../../../GYAKORLAS/ZH/proba2/04-4-csomag-es-harom-muvelet.md) · [ZH2 / 4. Óradíjkezelő csomag](../../../GYAKORLAS/ZH/zh2/04-4-oradijkezelo-csomag.md).

---

[← 3. Kurzoros bejárás](03-3-kurzoros-bejaras.md) · [Következő → PL/SQL vezérlés és kimenet · feladatmondatok példákkal](../ertelmezes/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kurzor.md)
