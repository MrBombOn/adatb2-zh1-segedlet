# „Listát adjon vissza” és „pontosan egy jelzőelem”

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Írd fel a kimenet alakját három esetre. Két találatból két objektum lesz. Nulla találatból lehet inicializált üres lista. Ha külön jelzőelemet kérnek, annak ténylegesen szerepelnie kell a listában.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/objektum.md)

```sql
<lista>.EXTEND;
```

**A kódrészlet olvasása.** Egy inicializált nested table végén új helyet nyit. Az új helyre a megfelelő típusú objektum kerül. A BULK COLLECT közvetlenül gyűjt, így üres eredmény esetén a kivételág helyett üres gyűjteményt kaphatsz.

**Próbáld ki.** Ellenőrizd a COUNT értékét és az első elem attribútumait, ha van első elem. Az egy NULL mezős objektum és az üres lista eltérő darabszámot ad.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy vagy több rekordot objektumlistában adj vissza.”

1. Határozd meg egyetlen elem típusát. Egy forrássor kerüljön egy megfelelő típusú listaelembe.
2. Üres eredményre külön írd fel, inicializált üres listát, NULL-t vagy jelzőelemet kérnek-e. A lista darabszáma ezt megkülönbözteti.
3. Próbálj két különböző mezőértékű rekordot. Ellenőrizd a lista hosszát, majd mindkét elem mezőit is.

**Hasonló művelet korábbi lapon:** [ZH2 / 2. Dolgozóhoz tartozó objektumlista](../../../GYAKORLAS/ZH/zh2/02-2-dolgozohoz-tartozo-objektumlista.md) · [ZH2-POT / 2. Hiányzó szülő és üres lista](../../../GYAKORLAS/ZH/zh2-pot/02-2-hianyzo-szulo-es-ures-lista.md).

---

[← „Csak két paramétert várjon”](01-csak-ket-parametert-varjon.md) · [Következő → „Szövegként használt kulccsal járd be”](03-szovegkent-hasznalt-kulccsal-jard-be.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/objektum.md)
