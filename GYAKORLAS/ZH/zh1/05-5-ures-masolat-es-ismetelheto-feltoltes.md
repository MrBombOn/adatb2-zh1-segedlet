# 5. Üres másolat és ismételhető feltöltés

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Két lépés van. A szerkezet átvételéhez először nyisd meg az Adat mappában az Üres másolat részt. A feltöltésnél gondold végig, melyik kulcs jelenti ugyanazt a sort a forrásban és a célban.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
MERGE INTO <cel> c USING <forras> f
ON (c.<kulcs> = f.<kulcs>)
WHEN NOT MATCHED THEN
  INSERT (<kulcs>) VALUES (f.<kulcs>);
```

A c és f a táblák rövid neve. A hiányzó kulcsot a WHEN NOT MATCHED THEN INSERT ág kezeli. Az oszloplista a célhoz, az értéklista a forráshoz tartozik. Kétszeri feltöltés után is ugyanannyi különböző kulcsot várj.

**Önellenőrzés.** Közvetlenül létrehozás után nulla sort vársz. Az első feltöltés után a forrás darabszámát, a második után ugyanannyit. Csak a feltöltést ismételd.

[Részletesen: Csak hiányzó kulcs](../../../TEMAK/ADAT/README.md#lepes-3) · [Értelmezési példa: „Egyszerre több sort” és „ha már megvan”](../../../TEMAK/ADAT/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Csak azokat vedd át, amelyek még hiányoznak.”

1. Kulcsokkal számolj: ha a forrás 2 és 3, a cél 2, pontosan a 3-as szúrandó be.
2. Az ON feltételbe az azonosság üzleti kulcsát tedd. A leírás vagy más változó adat egyeztetési feltétellé tétele téves új sort eredményezhet.
3. Másodszorra azonos bemenettel nulla új sort várj. A már meglévő 2-es egy nem kulcs mezője is maradjon meg, ha kizárólag beszúrást kértek.

---

[← 4. Öt-öt kapcsolódó sor](04-4-ot-ot-kapcsolodo-sor.md) · [Következő → 6. Dátum szerinti szétválogatás](06-6-datum-szerinti-szetvalogatas.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
