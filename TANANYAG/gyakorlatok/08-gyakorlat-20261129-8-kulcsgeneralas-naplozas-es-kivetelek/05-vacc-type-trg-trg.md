# 05_vacc_type_trg.trg · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (8) · Kulcsgenerálás, naplózás és kivételek

Kövesd az eseményláncot a beszúrástól a triggeren keresztül a naplóig. Kísérletként írd fel, rollback után melyik változás maradhat meg, ha a napló autonóm tranzakcióban készült. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#hibak)

## Mit keress a saját példányodban?

Azonosítsd a deklarált típust vagy a hívott programegységet. Nézd meg a fájl előfeltételeit és a létrejövő objektumot a csomag többi fájljában.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az azonosító beszúráskor keletkezzen.”

1. Táblánként ellenőrizd, melyik kulcsot és melyik szekvenciát párosítod. A kezdőértéket még betöltés előtt állítsd be.
2. A sortrigger fordítását az első INSERT előtt ellenőrizd. A NEXTVAL próbából történő meghívása is elfogyaszt egy értéket.
3. Az első ténylegesen beszúrt sort kérdezd le. Utána nézd meg, hogy a kapcsolt tesztsor ugyanarra a kulcsra mutat-e.

**Hasonló művelet korábbi lapon:** [PROBA3 / 1. Automatikus kulcsok a betöltés előtt](../../../GYAKORLAS/ZH/proba3/01-1-automatikus-kulcsok-a-betoltes-elott.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `BEFORE INSERT` – a beszúrás előtti esemény.

---

[← 04_dog_manager_vacc_type_alters_seq.sql · olvasási útmutató](04-dog-manager-vacc-type-alters-seq-sql.md) · [Következő → 06_dog_manager_vacc_type_h.sql · olvasási útmutató](06-dog-manager-vacc-type-h-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
