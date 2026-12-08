# 7. Ütemezés és végellenőrzés

[START · összes állomás](README.md) · [Keresés művelet szerint](../TEMAK/README.md)

Az időzítésbe már kipróbált eljárást köss. Egyszeri, kézi és ismétlődő futásnál külön ellenőrizd az indítást és az adatváltozást.

| Ha ezt kérik | Nyisd meg | Így döntsd el |
|---|---|---|
| Lejárt és még nyitott sorok állapotváltása | [9 · Lejárt tételek állapotváltása és kézi teszt](../TEMAK/HALADO/peldak/idozites.md) | Teszteld külön a tegnapi, mai és későbbi dátumot. Az UPDATE feltételébe az állapot és a határidő is kerüljön. |
| Job létrehozása és kézi próba | [9 · Lejárt tételek állapotváltása és kézi teszt](../TEMAK/HALADO/peldak/idozites.md) | CREATE_JOB után RUN_JOB-bal különítsd el a programhibát a naptárbeállítástól. |
| Nem fordul, nem fut, rossz a darabszám | [Elakadtam · a hibaüzenettől a következő próbáig](../TEMAK/HIBAKERESO/README.md) | Olvasd el az első hibakódot. Ellenőrizd a sémát, a USER_ERRORS sorait és egy kis adathalmazon a tényleges eredményt. |

**Akkor vagy kész ezzel az ággal, ha:** Az objektumok érvényesek, a rendszer egyszeri és ismételt hívásnál is a kért eredményt adja.

[← Vissza](06-osszetett.md) · [Tovább → Önálló gyakorlás](../GYAKORLAS/README.md)
