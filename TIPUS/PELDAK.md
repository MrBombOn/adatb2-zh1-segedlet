# Objektumok és listák · feladatmondatok példákkal

[Szintaxis és lépések](README.md) · [Minden témakör](../FELISMERES.md)

- [„Csak két paramétert várjon”](#pelda-1)
- [„Listát adjon vissza” és „pontosan egy jelzőelem”](#pelda-2)
- [„Szövegként használt kulccsal járd be”](#pelda-3)

<a id="pelda-1"></a>

## „Csak két paramétert várjon”

Írd fel az összes tárolt attribútumot az egyik oszlopba, a bemeneteket a másikba. Egy mintacímkéhez lehet két bemenet, például név és jel, miközben az objektum harmadik mezője az induló sorszám.

```sql
SELF.<attributum> := <parameter>;
```

**A kódrészlet olvasása.** A bal oldal az épülő példány mezője. A jobb oldal érkezhet paraméterből vagy egy előírt alapértékből. A konstruktor fejléce és törzse ugyanazokat a bemeneteket használja.

**Próbáld ki.** Két eltérő bemenettel készíts két példányt. A változó mezők térjenek el, az előírt alapérték mindkettőben egyezzen.

<a id="pelda-2"></a>

## „Listát adjon vissza” és „pontosan egy jelzőelem”

Írd fel a kimenet alakját három esetre. Két találatból két objektum lesz. Nulla találatból lehet inicializált üres lista. Ha külön jelzőelemet kérnek, annak ténylegesen szerepelnie kell a listában.

```sql
<lista>.EXTEND;
```

**A kódrészlet olvasása.** Egy inicializált nested table végén új helyet nyit. Az új helyre a megfelelő típusú objektum kerül. A BULK COLLECT közvetlenül gyűjt, így üres eredmény esetén a kivételág helyett üres gyűjteményt kaphatsz.

**Próbáld ki.** Ellenőrizd a COUNT értékét és az első elem attribútumait, ha van első elem. Az egy NULL mezős objektum és az üres lista eltérő darabszámot ad.

<a id="pelda-3"></a>

## „Szövegként használt kulccsal járd be”

Egy asszociatív tömbben a kulcs lehet például '10' és '30'. A köztes '11' kulcs létezésére nincs garancia. A bejárás következő állomását a tömbtől kérdezd.

```sql
<kulcs> := <tomb>.NEXT(<kulcs>);
```

**A kódrészlet olvasása.** Az első kulcsot FIRST adja. Az utolsó után a NEXT eredménye NULL. A szöveges kulcsok rendezési sorrendje eltérhet a számok nagyságrendjétől. A kulcs és a rajta tárolt megjelenítendő érték két külön dolog.

**Próbáld ki.** Ha a tárolt szövegek P és Q, a választott elválasztóval például P/Q várható a megfelelő sorrendben. Üres tömbnél ne írj ki magányos elválasztót.
