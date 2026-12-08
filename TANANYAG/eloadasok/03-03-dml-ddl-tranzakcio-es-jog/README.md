# 03. DML, DDL, tranzakció és jog

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A DELETE sorokat érint, a DROP a sémaobjektumot. DDL előtt gondolj az implicit commitra. Idegen séma táblájának olvasásához objektumjog kellhet. A synonym egy név, a hozzáférést külön jog adja. [Kapcsolódó magyarázat](../../../TEMAK/FOGALMAK/sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik adat teljesíti az összetett feltételt?”

1. Bontsd a feltételt külön elemi kérdésekre, és írd fel, AND vagy OR köti-e össze őket.
2. Válassz olyan bemenetet, amelynél csak az első kérdés igaz, majd olyat, amelynél csak a második. Így látható, szükség van-e zárójelre.
3. Küszöbnél teszteld a pontos egyenlőséget, hiányzó adatnál pedig a NULL esetét. A WHERE csak igaz eredménynél tartja meg a sort.

## Hogyan próbáljam ki a módosítást véglegesítés nélkül?

~~~sql
CREATE TABLE eg_tx (id NUMBER PRIMARY KEY, db NUMBER);
INSERT INTO eg_tx VALUES (1,4);
COMMIT;
SAVEPOINT elotte;
UPDATE eg_tx SET db = db + 2 WHERE id = 1;
SELECT db FROM eg_tx WHERE id = 1;
ROLLBACK TO elotte;
SELECT db FROM eg_tx WHERE id = 1;
~~~

A két eredmény 6 és 4. A mentési pont létrehozása és a rollback közé ne tegyél DDL-t, mert az implicit commit lezárja a tranzakciót.

---

[← 02. SQL, modell és normalizálás](../02-02-sql-modell-es-normalizalas/README.md) · [Következő → 04. Táblák, nézetek, indexek és partíciók](../04-04-tablak-nezetek-indexek-es-particiok/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/modositas.md)
