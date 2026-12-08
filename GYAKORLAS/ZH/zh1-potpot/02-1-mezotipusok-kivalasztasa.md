# 1. Mezőtípusok kiválasztása

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A telefon szövegként megtartja a vezető nullát. A járműkódhoz egy karakter kell. A távolság típusánál a teljes számjegyszámot és a tizedesek számát külön olvasd ki.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../../TEMAK/TABLA/peldak/adattipus.md)

```sql
CREATE TABLE <tabla> (
  <oszlop1> <tipus1>,
  <oszlop2> <tipus2>
);
```

A zárójelben oszlopnév és típus párok állnak. Az utolsó pár után nincs vessző. Egy oszlop például cimke VARCHAR2(40 CHAR). NUMBER(6,3) összesen hat számjegyet enged, ebből hármat a tizedesjel után. A DATE időrészt is tárol.

**Önellenőrzés.** Próbálj három tizedesjegyű adatot és vezető nullás telefonszámot.

[Részletesen: Oszlopdefiníció](../../../TEMAK/TABLA/README.md#lepes-1) · [Értelmezési példa: „Összesen hat számjegy, három tizedes”](../../../TEMAK/TABLA/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik táblában tároljam ezt az adatot?”

1. Írj két külön eseményt ugyanahhoz az eszközhöz. Jelöld, mely tulajdonság marad közös és melyik változik eseményenként.
2. Rendelj oszloptípust a tárolt jelentéshez. A `0012` kód szövegként megtartja a vezető nullákat.
3. Rajzolj be egy második eseménysort. A két eseménynek külön azonosítója, de ugyanaz az eszközhivatkozása lehet.

**Hasonló művelet korábbi lapon:** [ZH1 / 2. Két összefüggő tábla](../zh1/02-2-ket-osszefuggo-tabla.md) · [ZH1-POT / 1. Szülő és eseménytábla](../zh1-pot/02-1-szulo-es-esemenytabla.md).

---

[← 0. Ismételhető séma-előkészítés](01-0-ismetelheto-sema-elokeszites.md) · [Következő → 2. Megszorítások utólag](03-2-megszoritasok-utolag.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TABLA/peldak/adattipus.md)
