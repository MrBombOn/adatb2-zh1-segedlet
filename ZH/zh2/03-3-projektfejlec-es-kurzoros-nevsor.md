# 3. Projektfejléc és kurzoros névsor

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A projekt nevét egyetlen soros beolvasással kérd. A megnevezett kurzort ezután FOR ciklussal járd be, így az Oracle végzi a megnyitást és zárást. A hiányzó fejléc ágán fejezd be a feldolgozást.

**Szintaktikai kapaszkodó**

```sql
CURSOR <kurzor> IS <lekerdezes>;
FOR r IN <kurzor> LOOP
```

Első sor a deklarációba, második a végrehajtható részbe kerül. Az r egy eredménysor, a mezőt r.<oszlop> formában éred el. A ciklust END LOOP zárja. Implicit kurzoros FOR esetében a név helyén a zárójelezett lekérdezés áll.

**Önellenőrzés.** Próbáld létező, de résztvevő nélküli projekttel és hiányzó projekttel. Különböző konzolkimenetet vársz.

[Részletesen: Kurzoros bejárás](../../PROGRAM/README.md#lepes-3) · [Értelmezési példa: „A kurzor kezelését az Oracle végezze”](../../PROGRAM/PELDAK.md#pelda-3)
