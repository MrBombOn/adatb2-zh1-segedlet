# 08. Tranzakciók, zárak és autonóm műveletek

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A sorzárat külön munkamenetből próbáld. Ha két tranzakció ellentétes sorrendben vár egymás erőforrására, deadlock alakulhat ki. Autonóm napló esetén a napló és az üzleti módosítás külön zárul. [Kapcsolódó magyarázat](../../../ZH/zh3-levezetes.md#zarolas)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Másik tranzakció ne tudja közben átírni.”

1. Válassz ki egy azonosítót két külön munkamenethez. Az elsőben a célzott sor olvasásával együtt kérd a zárat.
2. A másodikból ugyanazt a kulcsot próbáld meg. A NOWAIT azonnal jelez, a sima zárolás várakozhat.
3. Zárd le az első tranzakciót, majd ismételd meg a második próbát. Egy másik kulccsal végzett próba segít elkülöníteni a sorok hatását.
