# 2. Két összefüggő tábla

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Oszd két listára az adatokat aszerint, melyik entitást jellemzik. Az azonosító és ár szám, a megnevezés szöveg, a regisztráció dátum. A kapcsolat hivatkozó oldala a sok példányt tartalmazó táblába kerül.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../../TEMAK/TABLA/peldak/kulcs.md)

```sql
CREATE TABLE <tabla> (
  <oszlop1> <tipus1>,
  <oszlop2> <tipus2>
);
```

A zárójelben oszlopnév és típus párok állnak. Az utolsó pár után nincs vessző. Egy oszlop például cimke VARCHAR2(40 CHAR). NUMBER(6,3) összesen hat számjegyet enged, ebből hármat a tizedesjel után. A DATE időrészt is tárol.

**Önellenőrzés.** Minden kért mező pontosan egy helyen szerepeljen. A kötelező név kihagyása váltson ki hibát.

[Részletesen: Oszlopdefiníció](../../../TEMAK/TABLA/README.md#lepes-1) · [Értelmezési példa: „Tároljuk” és „egy elemhez több esemény tartozhat”](../../../TEMAK/TABLA/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik táblában tároljam ezt az adatot?”

1. Írj két külön eseményt ugyanahhoz az eszközhöz. Jelöld, mely tulajdonság marad közös és melyik változik eseményenként.
2. Rendelj oszloptípust a tárolt jelentéshez. A `0012` kód szövegként megtartja a vezető nullákat.
3. Rajzolj be egy második eseménysort. A két eseménynek külön azonosítója, de ugyanaz az eszközhivatkozása lehet.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 1. Szülő és eseménytábla](../zh1-pot/02-1-szulo-es-esemenytabla.md) · [ZH1-POTPOT / 1. Mezőtípusok kiválasztása](../zh1-potpot/02-1-mezotipusok-kivalasztasa.md).

---

[← 1. Saját séma](01-1-sajat-sema.md) · [Következő → 3. Névvel ellátott megszorítások](03-3-nevvel-ellatott-megszoritasok.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TABLA/peldak/kulcs.md)
