# „A kurzor kezelését az Oracle végezze”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

A megnevezett kurzor deklarációjában rögzíted a lekérdezést. A kurzoros FOR minden talált sorhoz ad egy rekordot. Egy számított oszlopot nevezhetsz el úgy, hogy a ciklusban könnyen elérd.

```sql
FOR sor IN <kurzor_neve> LOOP
```

**A kódrészlet olvasása.** A sor a ciklus aktuális rekordja. Ha a lekérdezésben AS mertek az alias, akkor sor.mertek olvasható. A ciklus végéhez END LOOP tartozik. Az első sor kezeléséhez sem kell külön FETCH.

**Próbáld ki.** Üres, egy- és kétsoros lekérdezésnél rendre 0, 1, 2 feldolgozást várj. A fejléc kiírása kívül lehet, ha egyszer kérik.
