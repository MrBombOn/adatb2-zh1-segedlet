# Nézetek és sémaobjektumok

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/SQL/README.md)

- `CREATE OR REPLACE VIEW <nev> AS <select>`. A nézet lekérdezést tárol. Aggregált nézet általában nem közvetlenül írható. Egyszerű, módosítható nézetnél `WITH CHECK OPTION` a szűrőnek megfelelő állapotot védi, `WITH READ ONLY` tiltja a DML-t. Összetett nézethez szükség esetén `INSTEAD OF` trigger.
- `CREATE INDEX <idx> ON <tabla> (<oszlop>)` segíthet a keresésben, íráskor fenntartási költsége van. A partíció nagy táblát rendez elkülöníthető részekbe. Tartományos váz: `PARTITION BY RANGE (<kulcs>) (PARTITION <resz> VALUES LESS THAN (<hatar>), PARTITION <maradek> VALUES LESS THAN (MAXVALUE))`. Elérhetőség kiadástól függ.
- A tablespace logikai tároló, datafile a hozzá tartozó fizikai fájl. Az instance memóriából és háttérfolyamatokból áll. Normalizáláskor különítsd el az entitásokat, és az egy-a-többhöz kapcsolatot FK-val, a több-a-többhöz kapcsolatot kapcsolótáblával ábrázold. A kapcsolótábla üzleti egyediségét külön ellenőrizd.

[Oracle 11gR2 SQL Language Reference](https://docs.oracle.com/cd/E11882_01/server.112/e41084/toc.htm)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A lekérdezés legyen újra használható nézetként.”

1. Előbb külön futtasd a nézetbe szánt SELECT-et. Nevezd el a számított kimeneti oszlopokat.
2. Készítsd el a nézetet, majd a nézet nevéből indított olvasással próbáld. A végeredmény megjelenítési sorrendjét a használó lekérdezésben add meg.
3. Ugyanabban a munkamenetben változtass egy próbaalapsort és olvasd vissza a normál nézetet. A várt változásnak látszania kell.

---

[← Adatmódosítás](../../ADAT/fogalmak/03-adatmodositas.md) · [Következő → PL/SQL programok](../../FOGALMAK/PLSQL/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../SEMA/peldak/sema.md)
