-- KUTATOLAB: egy teljesen uj, fiktiv, otthoni gyakorlo adatbazis.
-- Egyszer futtasd ures sajat semaban, NEM SYSTEM-kent.
-- Reset: zard be a kapcsolatokat es a 01. fejezet szerint hozd ujra letre a KUTATOLAB semat.
CREATE TABLE allomas (
    id NUMBER,
    nev VARCHAR2(100 CHAR) CONSTRAINT allomas_nev_nn NOT NULL,
    kod VARCHAR2(20 CHAR) CONSTRAINT allomas_kod_nn NOT NULL
);
CREATE TABLE muszer (
    id NUMBER,
    allomas_id NUMBER CONSTRAINT muszer_allomas_nn NOT NULL,
    sorozatszam VARCHAR2(30 CHAR) CONSTRAINT muszer_sorszam_nn NOT NULL,
    tipus CHAR(1 CHAR) CONSTRAINT muszer_tipus_nn NOT NULL,
    tartomany NUMBER(6,2) CONSTRAINT muszer_tartomany_nn NOT NULL,
    allapot VARCHAR2(20 CHAR) DEFAULT 'UZEMEL' NOT NULL,
    uzembe_datum DATE NOT NULL
);
CREATE TABLE meres(
    id NUMBER,
    muszer_id NUMBER CONSTRAINT meres_muszer_nn NOT NULL,
    ertek NUMBER(8,2) CONSTRAINT meres_ertek_nn NOT NULL,
    meres_datum DATE DEFAULT SYSDATE NOT NULL
);
ALTER TABLE allomas ADD CONSTRAINT allomas_id_pk PRIMARY KEY(id);
ALTER TABLE allomas ADD CONSTRAINT allomas_kod_uk UNIQUE(kod);
ALTER TABLE allomas ADD CONSTRAINT allomas_nev_ck CHECK(LENGTH(nev)>=4);
ALTER TABLE muszer ADD CONSTRAINT muszer_id_pk PRIMARY KEY(id);
ALTER TABLE muszer ADD CONSTRAINT muszer_allomas_fk FOREIGN KEY(allomas_id) REFERENCES allomas(id);
ALTER TABLE muszer ADD CONSTRAINT muszer_sorszam_uk UNIQUE(sorozatszam);
ALTER TABLE muszer ADD CONSTRAINT muszer_tartomany_ck CHECK(tartomany>0);
ALTER TABLE meres ADD CONSTRAINT meres_id_pk PRIMARY KEY(id);
ALTER TABLE meres ADD CONSTRAINT meres_muszer_fk FOREIGN KEY(muszer_id) REFERENCES muszer(id);
INSERT INTO allomas VALUES(1,'Eszaki kutatoallomas','A01');
INSERT INTO allomas VALUES(2,'Deli kutatoallomas','A02');
INSERT INTO allomas VALUES(3,'Keleti kutatoallomas','A03');
INSERT INTO muszer VALUES(101,1,'LAB-A','H',60,'UZEMEL',ADD_MONTHS(TRUNC(SYSDATE),-9));
INSERT INTO muszer VALUES(102,1,'LAB-B','N',25,'UZEMEL',ADD_MONTHS(TRUNC(SYSDATE),-1));
INSERT INTO muszer VALUES(103,2,'LAB-C','P',80,'SZERVIZ',ADD_MONTHS(TRUNC(SYSDATE),-8));
INSERT INTO muszer VALUES(104,2,'LAB-D','H',20,'UZEMEL',TRUNC(SYSDATE)-2);
INSERT INTO meres VALUES(1,101,12,TRUNC(SYSDATE)-2);
INSERT INTO meres VALUES(2,101,18,TRUNC(SYSDATE)-1);
INSERT INTO meres VALUES(3,101,21,TRUNC(SYSDATE));
INSERT INTO meres VALUES(4,102,7,TRUNC(SYSDATE)-3);
INSERT INTO meres VALUES(5,103,23,TRUNC(SYSDATE)-1);
COMMIT;
SELECT COUNT(*) AS allomas_db FROM allomas;
SELECT COUNT(*) AS muszer_db FROM muszer;
SELECT COUNT(*) AS meres_db FROM meres;
