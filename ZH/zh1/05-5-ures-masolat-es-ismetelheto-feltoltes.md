# 5. Üres másolat és ismételhető feltöltés

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Két lépés van. A szerkezet átvételéhez először nyisd meg az Adat mappában az Üres másolat részt. A feltöltésnél gondold végig, melyik kulcs jelenti ugyanazt a sort a forrásban és a célban.

**Szintaktikai kapaszkodó**

```sql
MERGE INTO <cel> c USING <forras> f
ON (c.<kulcs> = f.<kulcs>)
```

A c és f a táblák rövid neve. A hiányzó kulcsot a WHEN NOT MATCHED THEN INSERT ág kezeli. Az oszloplista a célhoz, az értéklista a forráshoz tartozik. Kétszeri feltöltés után is ugyanannyi különböző kulcsot várj.

**Önellenőrzés.** Közvetlenül létrehozás után nulla sort vársz. Az első feltöltés után a forrás darabszámát, a második után ugyanannyit. Csak a feltöltést ismételd.

[Részletesen: Csak hiányzó kulcs](../../ADAT/README.md#lepes-3) · [Értelmezési példa: „Egyszerre több sort” és „ha már megvan”](../../ADAT/PELDAK.md#pelda-1)
