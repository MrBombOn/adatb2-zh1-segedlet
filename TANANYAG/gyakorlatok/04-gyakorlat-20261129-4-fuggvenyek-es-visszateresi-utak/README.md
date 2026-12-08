# Gyakorlat-20261129 (4) · Függvények és visszatérési utak

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Dátum mínusz szám napokkal tol vissza. A darabszám szerinti elágazást és a SELECT INTO kivételágait külön vizsgáld 0, 1, több eredmény mellett. [Kapcsolódó magyarázat](../../../PROGRAM/PELDAK.md)

- [00_sys.sql](00-sys-sql.md)
- [01_dog_manager.sql](01-dog-manager-sql.md)
- [02_get_prev_date.fnc](02-get-prev-date-fnc.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy azonosítóhoz egy adatot kérj le.”

1. Döntsd el, hogy a szűrő valóban egyedi-e. Az eredmény oszlopaihoz azonos sorrendű, típushelyes célváltozókat készíts.
2. Rajzold fel az egy, nulla és több eredmény útját. A hiányzó sor más eset, mint az egyetlen sorban tárolt NULL.
3. Egy egyedi kulcs hiányával a hiányágat tesztelheted. Többsoros kivételhez csak olyan gyakorlólekérdezést válassz, mely tényleg több sort adhat.

**Hasonló művelet korábbi lapon:** [PROBA2 / 2. Egy objektumot visszaadó függvény](../../../ZH/proba2/02-2-egy-objektumot-visszaado-fuggveny.md).
