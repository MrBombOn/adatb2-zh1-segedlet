# 6. Összetett módosítás, hibakezelés és keresés

[START · összes állomás](README.md) · [Keresés művelet szerint](../TEMAK/README.md)

Egy alprogramhoz először írd fel az előfeltételeket, a sikeres mellékhatást és azt, mi maradjon meg hiba után.

| Ha ezt kérik | Nyisd meg | Így döntsd el |
|---|---|---|
| A hibanapló rollback után is megmarad | [6 · Saját hiba és a visszagörgetést túlélő napló](../TEMAK/HALADO/peldak/naplo.md) | Saját tábla → autonóm naplózó eljárás → próba visszagörgetéssel. A saját hibakódot rendeld névhez. |
| Zárolás, létezés, pozitív érték, OK napló | [7 · Módosítás közös zárral, kétféle naplóval](../TEMAK/HALADO/peldak/modositas.md) | A zár után ellenőrizz, majd módosíts és írj sikernaplót. Külön próbáld az ismeretlen kulcsot, a NULL-t és a második kapcsolat zárütközését. |
| Csak konzolos hibaüzenetet kér | [1. Egy sor és kivételek](../TEMAK/PROGRAM/lepesek/01-1-egy-sor-es-kivetelek.md) | A rutinnév, a paraméterek és a hibahely együtt legyen olvasható. A hiba továbbadását az elvárt hívói viselkedés szerint válaszd. |
| Két opcionális szűrő, bind, saját találati lista | [8 · Két opcionális szűrő dinamikus SQL-ben, saját típuslistával](../TEMAK/HALADO/peldak/kereso.md) | Típusok → dinamikus SELECT → bindok. Próbáld mindkét szűrő nélkül, csak az elsővel, csak a másodikkal és mindkettővel. |

**Akkor vagy kész ezzel az ággal, ha:** A jó és hibás bemenetek útját is kipróbáltad. Ha háttérben kell futnia, előbb legyen kézzel tesztelhető eljárásod.

[← Vissza](05-program.md) · [Tovább → Ütemezés és végellenőrzés](07-utemezes.md)
