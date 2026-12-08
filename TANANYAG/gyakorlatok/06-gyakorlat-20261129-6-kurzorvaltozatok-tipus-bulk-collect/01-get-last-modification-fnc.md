# 01_get_last_modification.fnc · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT

A 04 jelű eljárás közvetlen FOR lekérdezéssel jár be, az 05 nevesített kurzoros FOR-ral, a 06 kézzel nyit és olvas. Hasonlítsd össze, ki zárja a kurzort. Az objektumlistás változatban a sor helyett példány kerül a gyűjteménybe. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/README.md)

## Mit keress a saját példányodban?

- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy azonosítóhoz egy adatot kérj le.”

1. Döntsd el, hogy a szűrő valóban egyedi-e. Az eredmény oszlopaihoz azonos sorrendű, típushelyes célváltozókat készíts.
2. Rajzold fel az egy, nulla és több eredmény útját. A hiányzó sor más eset, mint az egyetlen sorban tárolt NULL.
3. Egy egyedi kulcs hiányával a hiányágat tesztelheted. Többsoros kivételhez csak olyan gyakorlólekérdezést válassz, mely tényleg több sort adhat.

**Hasonló művelet korábbi lapon:** [PROBA2 / 2. Egy objektumot visszaadó függvény](../../../GYAKORLAS/ZH/proba2/02-2-egy-objektumot-visszaado-fuggveny.md).

---

[← 00_type_grant.sql · olvasási útmutató](00-type-grant-sql.md) · [Következő → 02_get_last_modification_v2.fnc · olvasási útmutató](02-get-last-modification-v2-fnc.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
