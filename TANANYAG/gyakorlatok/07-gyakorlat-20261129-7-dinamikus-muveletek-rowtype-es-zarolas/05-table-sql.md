# 05_table.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (7) · Dinamikus műveletek, %ROWTYPE és zárolás

Ugyanazt a kulcsot két külön sessionben vizsgáld. Írd fel külön, ki tartja az első zárat és mely műveletre vár a másik session. Egyetlen várakozás még nem jelent deadlockot. [Kapcsolódó magyarázat](../../../ZH/zh3-levezetes.md#zarolas)

## Mit keress a saját példányodban?

- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.
