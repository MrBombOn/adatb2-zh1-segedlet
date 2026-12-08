# „Listát adjon vissza” és „pontosan egy jelzőelem”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Írd fel a kimenet alakját három esetre. Két találatból két objektum lesz. Nulla találatból lehet inicializált üres lista. Ha külön jelzőelemet kérnek, annak ténylegesen szerepelnie kell a listában.

```sql
<lista>.EXTEND;
```

**A kódrészlet olvasása.** Egy inicializált nested table végén új helyet nyit. Az új helyre a megfelelő típusú objektum kerül. A BULK COLLECT közvetlenül gyűjt, így üres eredmény esetén a kivételág helyett üres gyűjteményt kaphatsz.

**Próbáld ki.** Ellenőrizd a COUNT értékét és az első elem attribútumait, ha van első elem. Az egy NULL mezős objektum és az üres lista eltérő darabszámot ad.
