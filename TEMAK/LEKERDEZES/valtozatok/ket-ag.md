# Két független gyermeklista összesítése

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Egy műhelyhez szerelők és gépek is tartoznak. Mindkét ág darabszámát kéred, műhelyenként egy sorban.

## Melyik szintaxist keresd?

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/nezet.md)

```sql
GROUP BY <szulo_id>
```

Először külön összesítsd a két gyermektáblát a közös szülőkulcson. Ellenőrizd, hogy mindkét részeredményben egy kulcs csak egyszer szerepel. Ezután kapcsolhatod őket a szülőkhöz. Hiányzó összesítésnél a kért megjelenítéstől függően NVL-lel adhatsz nullától különböző jelentésű számszerű 0-t.

## Milyen eredményt vársz?

Két szerelő és három gép közvetlen összekapcsolása hat kombináció. A várt darabszám 2 és 3. Teszteld külön az üres ágat is.

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy sor csoportonként, a nevek felsorolva.”

1. Fogalmazd meg a csoport azonosságát. Két azonos nevű, külön kulcsú szülő esetén a név önmagában kevés lehet.
2. A darabszám és a rendezett lista a SELECT két külön eredménye. A lista elválasztója szövegérték, a rendezése oszlop vagy kifejezés.
3. Azonos nevű elemeknél tisztázd, hogy eseményeket vagy különböző elemeket kell számolni. Két eseményből a darab akkor is kettő lehet, ha mindkét címke azonos.

**Hasonló művelet korábbi lapon:** [PROBA2 / 3. Nevek 0, 1 vagy több kapcsolatnál](../../../GYAKORLAS/ZH/proba2/03-3-nevek-0-1-vagy-tobb-kapcsolatnal.md) · [ZH1 / 7. Összesítő nézet](../../../GYAKORLAS/ZH/zh1/07-7-osszesito-nezet.md).

---

[← Csak azok, akikhez egyetlen megfelelő esemény sem tartozik](nincs-kapcsolat.md) · [Következő → Mindkettőben szereplő vagy csak az elsőben lévő kulcsok](halmaz.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/nezet.md)
