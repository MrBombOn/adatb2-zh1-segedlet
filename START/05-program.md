# 5. Eljárás, objektum, kurzor vagy csomag

[START · összes állomás](README.md) · [Keresés művelet szerint](../TEMAK/README.md)

A kért kimenetből indulj ki. Kiírt szöveg, OUT változó, függvényérték és SQL-ből olvasható objektumlista más hívási módot kíván.

| Ha ezt kérik | Nyisd meg | Így döntsd el |
|---|---|---|
| Egy vagy több OUT, soronkénti feldolgozás | [5 · Explicit kurzorból szövegindexű tömb, majd két kimenet](../TEMAK/PROGRAM/peldak/kurzor.md) | Explicit kurzor → tömb vagy összesítő változó → OUT. Próbáld ki nulla, egy és több kapcsolódó sorral. |
| Egy objektum, rövid konstruktor, saját lista | [Objektum, konstruktor és objektumlista egyben](../TEMAK/TIPUS/peldak/objektum.md) | Típusspecifikáció → szükség esetén típustörzs → listatípus → fogyasztó függvény. A típusok a felhasználás előtt legyenek érvényesek. |
| Privát csomagállapot, inicializálás | [4. Csomag és inicializálás](../TEMAK/PROGRAM/lepesek/04-4-csomag-es-inicializalas.md) | Különítsd el a publikus deklarációt, a törzs privát változóit és az inicializáló blokkot. Próbáld két hívással ugyanabban a kapcsolatban. |
| Egy sor hiánya vagy több találat | [1. Egy sor és kivételek](../TEMAK/PROGRAM/lepesek/01-1-egy-sor-es-kivetelek.md) | SELECT INTO esetén kezeld a várt sorszámot. Többsoros visszatéréshez kurzor vagy gyűjtemény kell. |

**Akkor vagy kész ezzel az ággal, ha:** A hívó a kért helyen és típusban kapja meg az eredményt. Külön hibakezelési vagy keresési feltételnél folytasd a 6. állomással.

[← Vissza](04-lekerdezes.md) · [Tovább → Összetett módosítás, hibakezelés és keresés](06-osszetett.md)
