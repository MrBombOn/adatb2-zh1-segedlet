# 3. Zárolt módosítás · a négy futási út

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

| Bemenet vagy állapot | Minek kell történnie? | Mit ellenőrzöl? |
|---|---|---|
| Létező kulcs, elfogadható új adat | A kiválasztott sor zárolása és a kért mezők módosítása | Elsőként a saját munkamenetedben nézd meg az új értékeket. |
| Hiányzó kulcs | A célzott keresés hiányágat vált ki | A paraméterek és eljárásnév szerepeljenek a kért kimenetben, a hívó az előírt kódot kapja. |
| Létező kulcs, hibás új érték | Az üzleti ellenőrzés leállítja a módosítást | A sor régi értékei maradjanak meg. |
| Más okból sikertelen művelet | A váratlan hibát rögzítő ág fut | A hívó a feladatban előírt általános hibát és leírást látja. |

**Miért a kereséssel együtt zárolsz?** Egy sima SELECT és a későbbi UPDATE között egy másik tranzakció átírhatná a vizsgált adatot. A célrekordot olvasó SELECT végére illeszthető a FOR UPDATE. A megvalósításban először írd le, ki fejezi be a tranzakciót. Az eljárás közepén kiadott COMMIT túl korán oldhatja fel a zárat.

**Kétablakos próba.** Két külön adatbázis-kapcsolatot nyiss. A kapcsolat fogjon meg egy sort. B kapcsolatból ugyanezt a sort vizsgáld NOWAIT próbával. Foglaltsági hibát vársz. Egy másik kulcsot B elérhet. A kapcsolatban zárd a tranzakciót, majd ismételd meg B próbáját. A második ablak önmagában nem bizonyít külön munkamenetet.

**Hibakezelési döntés.** A PUT_LINE az embernek ad visszajelzést, a RAISE vagy RAISE_APPLICATION_ERROR a hívó programnak. Ha a követelmény mindkettőt kéri, mindkét hatást ellenőrizd. NULL lehetséges bemenetnél a „pozitívnak kell lennie” feltételhez gondold végig az IS NULL ágat is. [Zárolás részletes példája](../../HALADO/PELDAK.md#pelda-2)
