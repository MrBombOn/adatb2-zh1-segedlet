# 08. Tranzakciók, zárak és autonóm műveletek

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A sorzárat külön munkamenetből próbáld. Ha két tranzakció ellentétes sorrendben vár egymás erőforrására, deadlock alakulhat ki. Autonóm napló esetén a napló és az üzleti módosítás külön zárul. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#zarolas)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Másik tranzakció ne tudja közben átírni.”

1. Válassz ki egy azonosítót két külön munkamenethez. Az elsőben a célzott sor olvasásával együtt kérd a zárat.
2. A másodikból ugyanazt a kulcsot próbáld meg. A NOWAIT azonnal jelez, a sima zárolás várakozhat.
3. Zárd le az első tranzakciót, majd ismételd meg a második próbát. Egy másik kulccsal végzett próba segít elkülöníteni a sorok hatását.

## Mikor szabadul fel egy sorzár?

~~~sql
CREATE TABLE eg_ora (id NUMBER PRIMARY KEY, perc NUMBER);
INSERT INTO eg_ora VALUES (1,10);
COMMIT;
SELECT id FROM eg_ora WHERE id = 1 FOR UPDATE NOWAIT;
~~~

Az első kapcsolatban hagyd nyitva a tranzakciót. Második, azonos sémájú kapcsolatban csak a SELECT-et futtasd. ORA-00054 várható. Az elsőben COMMIT; után a másodikban a SELECT már sikerül. Ott ROLLBACK; zárja a próbát.

---

[← 07. Objektumok, gyűjtemények és LOB](../07-07-objektumok-gyujtemenyek-es-lob/README.md) · [Következő → 09. Triggerek és szekvenciák](../09-09-triggerek-es-szekvenciak/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/naplo.md)
