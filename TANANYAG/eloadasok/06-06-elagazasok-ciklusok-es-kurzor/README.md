# 06. Elágazások, ciklusok és kurzor

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Egy sorhoz SELECT INTO, több sor feldolgozásához kurzor vagy tömeges gyűjtés alkalmas. A CASE ágak sorrendje számít, ha ugyanarra az adatra két feltétel is igaz. [Kapcsolódó magyarázat](../../../TEMAK/PROGRAM/README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egyesével dolgozd fel a találatokat.”

1. Először nézd meg a kurzor SELECT-jét két sorral. A felhasznált mezőknek legyen egyértelmű nevük.
2. Kézi FETCH esetén az olvasás után rögtön ellenőrizd a %NOTFOUND értékét. Kurzoros FOR-nál a ciklus végzi az olvasást.
3. Két találatból két feldolgozást várj. Ha az utolsó sor ismétlődik, nézd meg, hol van a kilépés a feldolgozáshoz képest.

**Hasonló művelet korábbi lapon:** [ZH2 / 3. Projektfejléc és kurzoros névsor](../../../GYAKORLAS/ZH/zh2/03-3-projektfejlec-es-kurzoros-nevsor.md).

## Mikor álljak meg explicit FETCH esetén?

~~~sql
DECLARE
  CURSOR c IS SELECT LEVEL AS n FROM dual CONNECT BY LEVEL <= 3;
  v NUMBER;
BEGIN
  OPEN c;
  LOOP
    FETCH c INTO v;
    EXIT WHEN c%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE(v);
  END LOOP;
  CLOSE c;
END;
/
~~~

1, 2, 3 jelenik meg. Az EXIT a FETCH után és a feldolgozás előtt van. Ha áthelyezed a kiírás utánra, sikertelen olvasást is feldolgozhatsz.

---

[← 05. Tárolt programok és csomagok](../05-05-tarolt-programok-es-csomagok/README.md) · [Következő → 07. Objektumok, gyűjtemények és LOB](../07-07-objektumok-gyujtemenyek-es-lob/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/PROGRAM/peldak/kurzor.md)
