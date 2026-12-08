# 1. Típus és paraméter nélküli konstruktor

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Az attribútumok típusát a forrásmezőkből vezesd le. A konstruktor deklarációja és megvalósítása külön type spec és body egységbe kerül.

**Szintaktikai kapaszkodó**

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

**Önellenőrzés.** Fordítás után hívd meg argumentum nélkül. Vizsgáld az objektum egy attribútumát.

[Részletesen: Konstruktor](../../TIPUS/README.md#lepes-1) · [Értelmezési példa: „Csak két paramétert várjon”](../../TIPUS/PELDAK.md#pelda-1)
