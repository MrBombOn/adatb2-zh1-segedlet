# 04. Táblák, nézetek, indexek és partíciók

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A constraint üzleti szabályt véd, az index hozzáférési útvonalat adhat. Tartománypartíciónál olvasd el, hogy a felső határ kizáró-e. Nézethez először a mögöttes SELECT-et futtasd le. [Kapcsolódó magyarázat](../../../TEMAK/FOGALMAK/sql.md#nézetek-és-sémaobjektumok)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A lekérdezés legyen újra használható nézetként.”

1. Előbb külön futtasd a nézetbe szánt SELECT-et. Nevezd el a számított kimeneti oszlopokat.
2. Készítsd el a nézetet, majd a nézet nevéből indított olvasással próbáld. A végeredmény megjelenítési sorrendjét a használó lekérdezésben add meg.
3. Ugyanabban a munkamenetben változtass egy próbaalapsort és olvasd vissza a normál nézetet. A várt változásnak látszania kell.

## Gyakran szűrök ugyanerre az oszlopra

~~~sql
CREATE TABLE eg_szonda (id NUMBER PRIMARY KEY, korzet VARCHAR2(20));
CREATE INDEX ix_eg_szonda_korzet ON eg_szonda (korzet);
SELECT index_name, column_name, column_position FROM user_ind_columns
WHERE table_name = 'EG_SZONDA' ORDER BY index_name,column_position;
~~~

A KORZET oszlop mellett az új index neve szerepel. Az index nem teszi egyedivé a körzetet. Particionálásnál más a cél: a sorok külön tárolási részekbe kerülnek, a VALUES LESS THAN felső határa kizáró.

## Tartománypartíció határa

Saját sémában, particionálást támogató és erre jogosított 11g-környezetben próbáld ki.

~~~sql
CREATE TABLE eg_idosor (nap DATE, jel NUMBER)
PARTITION BY RANGE (nap) (
  PARTITION p_elotte VALUES LESS THAN (DATE '2026-04-01'),
  PARTITION p_tobbi VALUES LESS THAN (MAXVALUE)
);
INSERT INTO eg_idosor VALUES (DATE '2026-04-01', 8);
SELECT jel FROM eg_idosor PARTITION (p_tobbi);
~~~

A felső határral egyező dátum a második partícióba kerül. A várt érték 8.

---

[← 03. DML, DDL, tranzakció és jog](../03-03-dml-ddl-tranzakcio-es-jog/README.md) · [Következő → 05. Tárolt programok és csomagok](../05-05-tarolt-programok-es-csomagok/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/LEKERDEZES/peldak/nezet.md)
