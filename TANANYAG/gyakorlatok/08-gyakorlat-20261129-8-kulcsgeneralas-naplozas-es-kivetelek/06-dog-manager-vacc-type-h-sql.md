# 06_dog_manager_vacc_type_h.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (8) · Kulcsgenerálás, naplózás és kivételek

Kövesd az eseményláncot a beszúrástól a triggeren keresztül a naplóig. Kísérletként írd fel, rollback után melyik változás maradhat meg, ha a napló autonóm tranzakcióban készült. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#hibak)

## Mit keress a saját példányodban?

- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az esemény maradjon meg akkor is, ha az üzleti változás visszagördül.”

1. Írj külön várt állapotot az üzleti táblára és a naplóra. A tranzakciók határa dönti el, melyik adat maradhat meg.
2. Naplózáshoz fogd meg a hibakódot és a kontextust. Autonóm rutinnál a saját tranzakció lezárása külön lépés.
3. Gyakorlósémában vizsgáld a fő művelet visszagörgetése után mindkét táblát. A fő tranzakció által fogott sor újbóli zárolása elakadást okozhat.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `CREATE TABLE` – a táblák definiálása.

---

[← 05_vacc_type_trg.trg · olvasási útmutató](05-vacc-type-trg-trg.md) · [Következő → 07_vacc_type_h_trg.trg · olvasási útmutató](07-vacc-type-h-trg-trg.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
