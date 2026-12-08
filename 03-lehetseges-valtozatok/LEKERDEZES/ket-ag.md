# Két független gyermeklista összesítése

[Kezdőlap](../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Egy műhelyhez szerelők és gépek is tartoznak. Mindkét ág darabszámát kéred, műhelyenként egy sorban.

## Melyik szintaxist keresd?

```sql
GROUP BY <szulo_id>
```

Először külön összesítsd a két gyermektáblát a közös szülőkulcson. Ellenőrizd, hogy mindkét részeredményben egy kulcs csak egyszer szerepel. Ezután kapcsolhatod őket a szülőkhöz. Hiányzó összesítésnél a kért megjelenítéstől függően NVL-lel adhatsz nullától különböző jelentésű számszerű 0-t.

## Milyen eredményt vársz?

Két szerelő és három gép közvetlen összekapcsolása hat kombináció. A várt darabszám 2 és 3. Teszteld külön az üres ágat is.

[Alapfogalmak és helyőrzők](../../LEKERDEZES/README.md)
