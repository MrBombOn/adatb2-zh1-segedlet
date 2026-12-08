# 3 · Üres szülősor, részletek, csoportösszeg és sorszám

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · [Próbaadatok](../../HALADO/peldak/trigger.md)

1. Milyen egy eredménysor? Egy műszer egy mérése. Ha nincs mérése, a műszerhez akkor is kell egy sor.
2. A FROM bal oldalára a teljesen megtartandó műszerlista kerül. Ha további tábla csak a gyermekből érhető el, oda is LEFT JOIN kell a hiányos sor megtartásához.
3. Az összeg minden részletsor mellett szerepel, ezért az OVER ablakot használjuk. Az összeg sávonként, a sorszám műszerenként indul újra.

~~~sql
CREATE OR REPLACE VIEW eg_meres_nezet AS
SELECT m.jel, m.sav,
       NVL(e.cim,'Nincs meres') AS targy,
       NVL(e.ido_perc,0) AS perc,
       SUM(NVL(e.ido_perc,0)) OVER (PARTITION BY m.sav) AS sav_perc,
       CASE WHEN e.id IS NOT NULL THEN
         ROW_NUMBER() OVER (PARTITION BY m.id ORDER BY e.ido_perc DESC, e.id)
       END AS sorszam
FROM eg_muszer m
LEFT JOIN eg_meres e ON e.muszer_id = m.id;

SELECT * FROM eg_meres_nezet ORDER BY jel, sorszam;
~~~

OPT-01 két sora Mars 18 (1.) és Hold 12 (2.). OPT-02 egy sort kap „Nincs meres”, 0 perc és NULL sorszám értékkel. Mindhárom sor sávösszege 30. Az ID holtversenyben is egyértelmű sorrendet ad. Ha csak nyitott méréseket szeretnél, de az összes műszert meg kell tartani, az ON feltételbe illeszd az állapotszűrést. A WHERE-ben az üres oldal NULL értékét is kiszűrnéd.

---

**Ellenőrzés a továbblépés előtt.** A nézet három sort ad, mindháromban 30 a sávösszeg.

[← 2 · Azonosító, auditmezők és próbabetöltés](../../HALADO/peldak/trigger.md) · [Következő → 4 · Archívum feltöltése ismételhető MERGE utasítással](../../ADAT/peldak/archiv.md) · [Elakadtam](../../HIBAKERESO/README.md)
