# Gyakorlat-20261129 (4) · Függvények és visszatérési utak

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Dátum mínusz szám napokkal tol vissza. A darabszám szerinti elágazást és a SELECT INTO kivételágait külön vizsgáld 0, 1, több eredmény mellett. [Kapcsolódó magyarázat](../../../TEMAK/PROGRAM/PELDAK.md)

- [00_sys.sql](00-sys-sql.md)
- [01_dog_manager.sql](01-dog-manager-sql.md)
- [02_get_prev_date.fnc](02-get-prev-date-fnc.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy azonosítóhoz egy adatot kérj le.”

1. Döntsd el, hogy a szűrő valóban egyedi-e. Az eredmény oszlopaihoz azonos sorrendű, típushelyes célváltozókat készíts.
2. Rajzold fel az egy, nulla és több eredmény útját. A hiányzó sor más eset, mint az egyetlen sorban tárolt NULL.
3. Egy egyedi kulcs hiányával a hiányágat tesztelheted. Többsoros kivételhez csak olyan gyakorlólekérdezést válassz, mely tényleg több sort adhat.

**Hasonló művelet korábbi lapon:** [PROBA2 / 2. Egy objektumot visszaadó függvény](../../../GYAKORLAS/ZH/proba2/02-2-egy-objektumot-visszaado-fuggveny.md).

## Milyen értéket adjak vissza, ha nincs találat?

~~~sql
CREATE OR REPLACE FUNCTION eg_elso(p_min NUMBER) RETURN NUMBER IS
  v NUMBER;
BEGIN
  SELECT MIN(n) INTO v FROM (SELECT LEVEL n FROM dual CONNECT BY LEVEL<=3)
  WHERE n >= p_min;
  RETURN v;
END;
/
SELECT eg_elso(2), eg_elso(5) FROM dual;
~~~

2 és NULL az eredmény. Csoportosítás nélküli MIN üres bemenetre is ad egy eredménysort. Emiatt itt a NO_DATA_FOUND ág nem futna le. Ha kivételt vár a hívó, az üres eredményt kifejezetten kezeld.

---

[← 04_select_view.sql · olvasási útmutató](../03-gyakorlat-20261129-3-nezet-es-modositas/04-select-view-sql.md) · [Következő → 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
