# 09. Triggerek és szekvenciák

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Válaszd meg az eseményt, az időpontot és a szintet. Sortriggerben az OLD és NEW szerepe INSERT, UPDATE és DELETE esetében eltér. Új kulcshoz előbb működő szekvencia szükséges. [Kapcsolódó magyarázat](../../../TEMAK/HALADO/README.md#lepes-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az azonosító beszúráskor keletkezzen.”

1. Táblánként ellenőrizd, melyik kulcsot és melyik szekvenciát párosítod. A kezdőértéket még betöltés előtt állítsd be.
2. A sortrigger fordítását az első INSERT előtt ellenőrizd. A NEXTVAL próbából történő meghívása is elfogyaszt egy értéket.
3. Az első ténylegesen beszúrt sort kérdezd le. Utána nézd meg, hogy a kapcsolt tesztsor ugyanarra a kulcsra mutat-e.

**Hasonló művelet korábbi lapon:** [PROBA3 / 1. Automatikus kulcsok a betöltés előtt](../../../GYAKORLAS/ZH/proba3/01-1-automatikus-kulcsok-a-betoltes-elott.md).

## Kell-e a kulcsot az INSERT-be írni?

~~~sql
CREATE TABLE eg_jeladas (id NUMBER PRIMARY KEY, jel CHAR(1));
CREATE SEQUENCE eg_jeladas_seq START WITH 81;
CREATE OR REPLACE TRIGGER eg_jeladas_bi BEFORE INSERT ON eg_jeladas
FOR EACH ROW
BEGIN
  IF :NEW.id IS NULL THEN :NEW.id := eg_jeladas_seq.NEXTVAL; END IF;
END;
/
INSERT INTO eg_jeladas (jel) VALUES ('A');
SELECT id,jel FROM eg_jeladas;
~~~

Tiszta induláskor 81 és A. Ha a következő sorszámot próbaként előre lekéred, elfogy. A rollback sem tekeri vissza a szekvenciát.

---

[← 08. Tranzakciók, zárak és autonóm műveletek](../08-08-tranzakciok-zarak-es-autonom-muveletek/README.md) · [Következő → 10. Kivételek és jobok](../10-10-kivetelek-es-jobok/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/trigger.md)
