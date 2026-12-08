# 4 · Archívum feltöltése ismételhető MERGE utasítással

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · [Próbaadatok](../../HALADO/peldak/trigger.md)

A „csak az új sorokat vedd át” azt jelenti, hogy a már archivált sor eredeti állapotát meg kell őrizni. Az ON feltétel azonosítja ugyanazt a mérést a két táblában. A WHEN NOT MATCHED ág egyetlen műveletet végez a hiányzó párokra.

~~~sql
CREATE TABLE eg_archiv (
  id NUMBER CONSTRAINT pk_eg_archiv PRIMARY KEY,
  targy VARCHAR2(60 CHAR), perc NUMBER(6,2)
);

CREATE OR REPLACE PROCEDURE eg_archival AS
BEGIN
  MERGE INTO eg_archiv a
  USING eg_meres e ON (a.id = e.id)
  WHEN NOT MATCHED THEN
    INSERT (id,targy,perc) VALUES (e.id,e.cim,e.ido_perc);
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('eg_archival: ' || SQLERRM);
    RAISE;
END;
/
BEGIN
  eg_archival;
  eg_archival;
END;
/
SELECT COUNT(*) AS archiv_sorok FROM eg_archiv;
~~~

Az első hívás két sort ad hozzá, a második nullát. A darabszám így is kettő. A forrás PK biztosítja, hogy egy azonosító csak egyszer forduljon elő. A MATCHED UPDATE ágat akkor add hozzá, ha a korábbi példány frissítése is követelmény. A tranzakció végéről a hívó dönt.

---

**Ellenőrzés a továbblépés előtt.** Két hívás után két archívsor látható. A szinkron próbáját itt COMMIT; paranccsal véglegesítheted.

[← 3 · Üres szülősor, részletek, csoportösszeg és sorszám](../../LEKERDEZES/peldak/nezet.md) · [Következő → 5 · Explicit kurzorból szövegindexű tömb, majd két kimenet](../../PROGRAM/peldak/kurzor.md) · [Elakadtam](../../HIBAKERESO/README.md)
