# 08_pkg_dog_owner.pck · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (8) · Kulcsgenerálás, naplózás és kivételek

Kövesd az eseményláncot a beszúrástól a triggeren keresztül a naplóig. Kísérletként írd fel, rollback után melyik változás maradhat meg, ha a napló autonóm tranzakcióban készült. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#hibak)

## Mit keress a saját példányodban?

- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen a csomagban egy közös alapérték.”

1. A fejléc alapján írj fel egy megengedett külső hívást. A csak belülről használt változót a törzsben deklaráld.
2. Az inicializálás kerüljön arra az útra, amely egyszer fut a csomag példányosításakor. Minden normál művelet saját alprogramba kerüljön.
3. Hívd meg kétszer ugyanabban a kapcsolatban, majd új kapcsolatban is. A munkamenetek csomagállapota elkülönül.

**Hasonló művelet korábbi lapon:** [PROBA2 / 4. Csomag és három művelet](../../../GYAKORLAS/ZH/proba2/04-4-csomag-es-harom-muvelet.md) · [ZH2 / 4. Óradíjkezelő csomag](../../../GYAKORLAS/ZH/zh2/04-4-oradijkezelo-csomag.md).

---

[← 07_vacc_type_h_trg.trg · olvasási útmutató](07-vacc-type-h-trg-trg.md) · [Következő → 09_dog_owner_ch_trg.trg · olvasási útmutató](09-dog-owner-ch-trg-trg.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
