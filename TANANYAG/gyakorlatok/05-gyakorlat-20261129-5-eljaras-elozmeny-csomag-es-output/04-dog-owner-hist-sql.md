# 04_dog_owner_hist.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (5) · Eljárás, előzmény, csomag és output

Kövesd végig a módosított kulcsot az eredeti és a történeti táblában. A tesztfájlban különítsd el a hívás paramétereit és a megfigyelt kimenetet. [Kapcsolódó magyarázat](../../../TEMAK/PROGRAM/README.md)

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

[← 03_add_vacc_type_test.tst · olvasási útmutató](03-add-vacc-type-test-tst.md) · [Következő → 05_change_owner.prc · olvasási útmutató](05-change-owner-prc.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
