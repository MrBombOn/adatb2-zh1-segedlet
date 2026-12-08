# 5 · Explicit kurzorból szövegindexű tömb, majd két kimenet

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · [Próbaadatok](../../HALADO/peldak/trigger.md)

Az IN megmondja, melyik műszert vizsgáljuk. Az első OUT a címlista, a második az aktivitási osztály. A kurzor deklarációjában egy lekérdezés áll. A FOR ciklus automatikusan megnyitja, soronként olvassa és lezárja ezt az explicit kurzort.

~~~sql
CREATE OR REPLACE PROCEDURE eg_osszegzes (
  p_muszer IN NUMBER, p_lista OUT VARCHAR2, p_osztaly OUT VARCHAR2
) AS
  CURSOR c_meres IS
    SELECT id, cim FROM eg_meres WHERE muszer_id = p_muszer;
  TYPE cim_tar IS TABLE OF eg_meres.cim%TYPE INDEX BY VARCHAR2(40);
  t cim_tar;
  k VARCHAR2(40);
BEGIN
  FOR r IN c_meres LOOP
    t(TO_CHAR(r.id)) := r.cim;
  END LOOP;
  p_lista := NULL;
  k := t.FIRST;
  WHILE k IS NOT NULL LOOP
    IF p_lista IS NOT NULL THEN p_lista := p_lista || ' / '; END IF;
    p_lista := p_lista || t(k);
    k := t.NEXT(k);
  END LOOP;
  IF p_lista IS NULL THEN p_lista := '-'; END IF;
  CASE
    WHEN t.COUNT = 0 THEN p_osztaly := 'ures';
    WHEN t.COUNT = 1 THEN p_osztaly := 'egyszeri';
    ELSE p_osztaly := 'ismetelt';
  END CASE;
END;
/
DECLARE
  v_lista VARCHAR2(32767);
  v_osztaly VARCHAR2(20);
BEGIN
  FOR r IN (SELECT id FROM eg_muszer ORDER BY id) LOOP
    eg_osszegzes(r.id,v_lista,v_osztaly);
    DBMS_OUTPUT.PUT_LINE(r.id || ': ' || v_lista || ' (' || v_osztaly || ')');
  END LOOP;
END;
/
~~~

A 41-es sorában két cím és „ismetelt”, a 42-esnél „- (ures)” jelenik meg. A tömb kulcsa mérési ID, így az ismétlődő címek sem írják felül egymást. A FIRST és NEXT valóban létező szöveges kulcsra lép. Szöveges indexelésnél a bejárás sorrendje nem garantált számsorrend. Nagy listánál a VARCHAR2 mérethatárát és a hívó kimeneti változójának méretét is figyelembe kell venni.

---

**Ellenőrzés a továbblépés előtt.** Mindkét műszerhez láttad az OUT eredményt, az üreshez kötőjelet.

[← 4 · Archívum feltöltése ismételhető MERGE utasítással](../../ADAT/peldak/archiv.md) · [Következő → Objektum, konstruktor és objektumlista egyben](../../TIPUS/peldak/objektum.md) · [Elakadtam](../../HIBAKERESO/README.md)
