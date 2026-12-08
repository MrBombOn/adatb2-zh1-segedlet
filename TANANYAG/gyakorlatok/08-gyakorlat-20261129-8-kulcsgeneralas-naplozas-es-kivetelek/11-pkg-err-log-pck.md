# 11_pkg_err_log.pck · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (8) · Kulcsgenerálás, naplózás és kivételek

Kövesd az eseményláncot a beszúrástól a triggeren keresztül a naplóig. Kísérletként írd fel, rollback után melyik változás maradhat meg, ha a napló autonóm tranzakcióban készült. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#hibak)

## Mit keress a saját példányodban?

- **INSERT INTO**. Beszúrás előtt párosítsd az oszlopokat a VALUES rész értékeivel, és ellenőrizd a már létező szülőkulcsot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az esemény maradjon meg akkor is, ha az üzleti változás visszagördül.”

1. Írj külön várt állapotot az üzleti táblára és a naplóra. A tranzakciók határa dönti el, melyik adat maradhat meg.
2. Naplózáshoz fogd meg a hibakódot és a kontextust. Autonóm rutinnál a saját tranzakció lezárása külön lépés.
3. Gyakorlósémában vizsgáld a fő művelet visszagörgetése után mindkét táblát. A fő tranzakció által fogott sor újbóli zárolása elakadást okozhat.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `INSERT INTO` – új sor felvétele.
- `COMMIT` – a tranzakció véglegesítése.

---

[← 10_err_log.sql · olvasási útmutató](10-err-log-sql.md) · [Következő → 12_pkg_exception.pks · olvasási útmutató](12-pkg-exception-pks.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
