# 03. DML, DDL, tranzakció és jog

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A DELETE sorokat érint, a DROP a sémaobjektumot. DDL előtt gondolj az implicit commitra. Idegen séma táblájának olvasásához objektumjog kellhet. A synonym egy név, a hozzáférést külön jog adja. [Kapcsolódó magyarázat](../../../SQL.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik adat teljesíti az összetett feltételt?”

1. Bontsd a feltételt külön elemi kérdésekre, és írd fel, AND vagy OR köti-e össze őket.
2. Válassz olyan bemenetet, amelynél csak az első kérdés igaz, majd olyat, amelynél csak a második. Így látható, szükség van-e zárójelre.
3. Küszöbnél teszteld a pontos egyenlőséget, hiányzó adatnál pedig a NULL esetét. A WHERE csak igaz eredménynél tartja meg a sort.
