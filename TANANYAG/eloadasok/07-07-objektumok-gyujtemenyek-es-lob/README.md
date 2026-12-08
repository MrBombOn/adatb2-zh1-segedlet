# 07. Objektumok, gyűjtemények és LOB

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A RECORD a PL/SQL blokk adatszerkezete lehet, az önálló SQL objektumtípus lekérdezésben és SQL listában is használható. Gyűjteménynél ellenőrizd az inicializálást és az indexelést. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/PELDAK.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy vagy több rekordot objektumlistában adj vissza.”

1. Határozd meg egyetlen elem típusát. Egy forrássor kerüljön egy megfelelő típusú listaelembe.
2. Üres eredményre külön írd fel, inicializált üres listát, NULL-t vagy jelzőelemet kérnek-e. A lista darabszáma ezt megkülönbözteti.
3. Próbálj két különböző mezőértékű rekordot. Ellenőrizd a lista hosszát, majd mindkét elem mezőit is.

**Hasonló művelet korábbi lapon:** [ZH2 / 2. Dolgozóhoz tartozó objektumlista](../../../GYAKORLAS/ZH/zh2/02-2-dolgozohoz-tartozo-objektumlista.md) · [ZH2-POT / 2. Hiányzó szülő és üres lista](../../../GYAKORLAS/ZH/zh2-pot/02-2-hianyzo-szulo-es-ures-lista.md).

## Hogyan járom be a törölt elemeket tartalmazó listát?

~~~sql
DECLARE
  TYPE szamok IS TABLE OF NUMBER;
  t szamok := szamok(10,20,30);
  i PLS_INTEGER;
BEGIN
  t.DELETE(2);
  i := t.FIRST;
  WHILE i IS NOT NULL LOOP
    DBMS_OUTPUT.PUT_LINE(i || '=' || t(i));
    i := t.NEXT(i);
  END LOOP;
END;
/
~~~

1=10 és 3=30 jelenik meg. A COUNT kettő, de a második index már hiányzik. A FIRST és a NEXT a valóban létező indexeket adja.

---

[← 06. Elágazások, ciklusok és kurzor](../06-06-elagazasok-ciklusok-es-kurzor/README.md) · [Következő → 08. Tranzakciók, zárak és autonóm műveletek](../08-08-tranzakciok-zarak-es-autonom-muveletek/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TIPUS/peldak/objektum.md)
