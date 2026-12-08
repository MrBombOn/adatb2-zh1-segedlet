# 01_sys_deadlock_grant.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (7) · Dinamikus műveletek, %ROWTYPE és zárolás

Ugyanazt a kulcsot két külön sessionben vizsgáld. Írd fel külön, ki tartja az első zárat és mely műveletre vár a másik session. Egyetlen várakozás még nem jelent deadlockot. [Kapcsolódó magyarázat](../../../ZH/zh3-levezetes.md#zarolas)

## Mit keress a saját példányodban?

Azonosítsd a deklarált típust vagy a hívott programegységet. Nézd meg a fájl előfeltételeit és a létrejövő objektumot a csomag többi fájljában.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.
