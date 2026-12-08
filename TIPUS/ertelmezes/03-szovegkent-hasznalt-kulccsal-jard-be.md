# „Szövegként használt kulccsal járd be”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Egy asszociatív tömbben a kulcs lehet például '10' és '30'. A köztes '11' kulcs létezésére nincs garancia. A bejárás következő állomását a tömbtől kérdezd.

```sql
<kulcs> := <tomb>.NEXT(<kulcs>);
```

**A kódrészlet olvasása.** Az első kulcsot FIRST adja. Az utolsó után a NEXT eredménye NULL. A szöveges kulcsok rendezési sorrendje eltérhet a számok nagyságrendjétől. A kulcs és a rajta tárolt megjelenítendő érték két külön dolog.

**Próbáld ki.** Ha a tárolt szövegek P és Q, a választott elválasztóval például P/Q várható a megfelelő sorrendben. Üres tömbnél ne írj ki magányos elválasztót.
