# 3. Csak hiányzó kulcs

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../peldak/archiv.md)

```sql
MERGE INTO <cel> c USING <forras> f
ON (c.<kulcs> = f.<kulcs>)
WHEN NOT MATCHED THEN
  INSERT (<kulcs>) VALUES (f.<kulcs>);
```

A c és f a táblák rövid neve. A hiányzó kulcsot a WHEN NOT MATCHED THEN INSERT ág kezeli. Az oszloplista a célhoz, az értéklista a forráshoz tartozik. Kétszeri feltöltés után is ugyanannyi különböző kulcsot várj.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Csak azokat vedd át, amelyek még hiányoznak.”

1. Kulcsokkal számolj: ha a forrás 2 és 3, a cél 2, pontosan a 3-as szúrandó be.
2. Az ON feltételbe az azonosság üzleti kulcsát tedd. A leírás vagy más változó adat egyeztetési feltétellé tétele téves új sort eredményezhet.
3. Másodszorra azonos bemenettel nulla új sort várj. A már meglévő 2-es egy nem kulcs mezője is maradjon meg, ha kizárólag beszúrást kértek.

**Hasonló művelet korábbi lapon:** [ZH1 / 5. Üres másolat és ismételhető feltöltés](../../../GYAKORLAS/ZH/zh1/05-5-ures-masolat-es-ismetelheto-feltoltes.md).

---

[← 2. Üres másolat és egyeztetés](02-2-ures-masolat-es-egyeztetes.md) · [Következő → 4. Dátum alapján szétválogatás](04-4-datum-alapjan-szetvalogatas.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/archiv.md)
