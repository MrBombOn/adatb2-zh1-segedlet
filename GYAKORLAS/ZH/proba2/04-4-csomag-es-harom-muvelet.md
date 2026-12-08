# 4. Csomag és három művelet

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Először az alapérték inicializálását tervezd meg. Az első függvény két számból képez értéket és külön hibakódokat ad. A második rutin küszöb alapján módosít, hibát a konzolra ír. A harmadik egy törzsadat után bejárja a kapcsolt neveket.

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

**Önellenőrzés.** A három rutint külön hívd meg. Próbálj hiányzó kulcsot, pontosan küszöbön álló sort és több kapcsolt nevet.

[Részletesen: Csomag és inicializálás](../../../TEMAK/PROGRAM/README.md#lepes-4) · [Értelmezési példa: „Privát”, „csomagszintű”, „inicializáláskor”](../../../TEMAK/PROGRAM/PELDAK.md#pelda-4)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen a csomagban egy közös alapérték.”

1. A fejléc alapján írj fel egy megengedett külső hívást. A csak belülről használt változót a törzsben deklaráld.
2. Az inicializálás kerüljön arra az útra, amely egyszer fut a csomag példányosításakor. Minden normál művelet saját alprogramba kerüljön.
3. Hívd meg kétszer ugyanabban a kapcsolatban, majd új kapcsolatban is. A munkamenetek csomagállapota elkülönül.

**Hasonló művelet korábbi lapon:** [ZH2 / 4. Óradíjkezelő csomag](../zh2/04-4-oradijkezelo-csomag.md) · [ZH2-POT / 4. Költség, kategória és módosítás](../zh2-pot/04-4-koltseg-kategoria-es-modositas.md).

---

[← 3. Nevek 0, 1 vagy több kapcsolatnál](03-3-nevek-0-1-vagy-tobb-kapcsolatnal.md) · [Következő → ZH2 · projektek és részvételek](../zh2.md) · összetett adatbázis-műveletek](../proba3/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
