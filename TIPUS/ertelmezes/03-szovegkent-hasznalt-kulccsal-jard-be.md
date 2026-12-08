# „Szövegként használt kulccsal járd be”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Egy asszociatív tömbben a kulcs lehet például '10' és '30'. A köztes '11' kulcs létezésére nincs garancia. A bejárás következő állomását a tömbtől kérdezd.

```sql
<kulcs> := <tomb>.NEXT(<kulcs>);
```

**A kódrészlet olvasása.** Az első kulcsot FIRST adja. Az utolsó után a NEXT eredménye NULL. A szöveges kulcsok rendezési sorrendje eltérhet a számok nagyságrendjétől. A kulcs és a rajta tárolt megjelenítendő érték két külön dolog.

**Próbáld ki.** Ha a tárolt szövegek P és Q, a választott elválasztóval például P/Q várható a megfelelő sorrendben. Üres tömbnél ne írj ki magányos elválasztót.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kulcsként szöveget használj.”

1. Írd fel külön a tömb kulcsának és értékének típusát. Számkulcs szöveggé alakításához gondoskodj következetes formáról.
2. Töltsd fel két nem szomszédos kulccsal és járd be FIRST, majd NEXT segítségével.
3. Az utolsó kulcs után a NEXT eredménye NULL. A kimenetben két elem között egy elválasztónak kell állnia.

**Hasonló művelet korábbi lapon:** [ZH2-POT / 3. Asszociatív tömb és OUT szöveg](../../ZH/zh2-pot/03-3-asszociativ-tomb-es-out-szoveg.md).
