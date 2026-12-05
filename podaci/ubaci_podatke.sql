--INSERT INTO tablica(atributi) VALUES(vrijednosti)

---materijali
INSERT INTO materijal(tip, kolicina) VALUES('PET200',200)
INSERT INTO materijal(tip, kolicina) VALUES('PET400',400)
INSERT INTO materijal(tip, kolicina) VALUES('ALU1000',1000)
INSERT INTO materijal(tip, kolicina) VALUES('ALU400',400)
INSERT INTO materijal(tip, kolicina) VALUES('Staklo',40)
INSERT INTO materijal(tip, kolicina) VALUES('KartonP',1)

---drzave
INSERT INTO drzava(d_naziv) VALUES('Hrvatska')
INSERT INTO drzava(d_naziv) VALUES('Slovenija')
INSERT INTO drzava(d_naziv) VALUES('Madarska')
INSERT INTO drzava(d_naziv) VALUES('Austrija')

---gradovi
INSERT INTO grad(g_naziv,drzava_id) VALUES('Split',1)
INSERT INTO grad(g_naziv,drzava_id) VALUES('Sibenik',1)
INSERT INTO grad(g_naziv,drzava_id) VALUES('Zagreb',1)

INSERT INTO grad(g_naziv,drzava_id) VALUES('Maribor',2)
INSERT INTO grad(g_naziv,drzava_id) VALUES('Celje',2)
INSERT INTO grad(g_naziv,drzava_id) VALUES('Ljubljana',2)

INSERT INTO grad(g_naziv,drzava_id) VALUES('Budimpesta',3)
INSERT INTO grad(g_naziv,drzava_id) VALUES('Sambotel',3)
INSERT INTO grad(g_naziv,drzava_id) VALUES('Segedin',3)

INSERT INTO grad(g_naziv,drzava_id) VALUES('Bec',4)
INSERT INTO grad(g_naziv,drzava_id) VALUES('Salzburg',4)
INSERT INTO grad(g_naziv,drzava_id) VALUES('Graz',4)

---firme

INSERT INTO firma(f_naziv,grad_id) VALUES('Split_firma_1',1)
INSERT INTO firma(f_naziv,grad_id) VALUES('Split_firma_2',1)
INSERT INTO firma(f_naziv,grad_id) VALUES('Split_firma_3',1)

INSERT INTO firma(f_naziv,grad_id) VALUES('Sibenik_firma_1',2)
INSERT INTO firma(f_naziv,grad_id) VALUES('Sibenik_firma_2',2)
INSERT INTO firma(f_naziv,grad_id) VALUES('Sibenik_firma_3',2)

INSERT INTO firma(f_naziv,grad_id) VALUES('Zagreb_firma_1',3)
INSERT INTO firma(f_naziv,grad_id) VALUES('Zagreb_firma_2',3)
INSERT INTO firma(f_naziv,grad_id) VALUES('Zagreb_firma_3',3)

INSERT INTO firma(f_naziv,grad_id) VALUES('Maribor_firma_1',4)
INSERT INTO firma(f_naziv,grad_id) VALUES('Maribor_firma_2',4)
INSERT INTO firma(f_naziv,grad_id) VALUES('Maribor_firma_3',4)

INSERT INTO firma(f_naziv,grad_id) VALUES('Celje_firma_1',5)
INSERT INTO firma(f_naziv,grad_id) VALUES('Celje_firma_2',5)
INSERT INTO firma(f_naziv,grad_id) VALUES('Celje_firma_3',5)

INSERT INTO firma(f_naziv,grad_id) VALUES('Ljubljana_firma_1',6)
INSERT INTO firma(f_naziv,grad_id) VALUES('Ljubljana_firma_2',6)
INSERT INTO firma(f_naziv,grad_id) VALUES('Ljubljana_firma_3',6)

INSERT INTO firma(f_naziv,grad_id) VALUES('Budimpesta_firma_1',7)
INSERT INTO firma(f_naziv,grad_id) VALUES('Budimpesta_firma_2',7)
INSERT INTO firma(f_naziv,grad_id) VALUES('Budimpesta_firma_3',7)

INSERT INTO firma(f_naziv,grad_id) VALUES('Sambotel_firma_1',8)
INSERT INTO firma(f_naziv,grad_id) VALUES('Sambotel_firma_2',8)
INSERT INTO firma(f_naziv,grad_id) VALUES('Sambotel_firma_3',8)

INSERT INTO firma(f_naziv,grad_id) VALUES('Segedin_firma_1',9)
INSERT INTO firma(f_naziv,grad_id) VALUES('Segedin_firma_2',9)
INSERT INTO firma(f_naziv,grad_id) VALUES('Segedin_firma_3',9)

INSERT INTO firma(f_naziv,grad_id) VALUES('Bec_firma_1',10)
INSERT INTO firma(f_naziv,grad_id) VALUES('Bec_firma_2',10)
INSERT INTO firma(f_naziv,grad_id) VALUES('Bec_firma_3',10)

INSERT INTO firma(f_naziv,grad_id) VALUES('Salzburg_firma_1',11)
INSERT INTO firma(f_naziv,grad_id) VALUES('Salzburg_firma_1',11)
INSERT INTO firma(f_naziv,grad_id) VALUES('Salzburg_firma_3',11)

INSERT INTO firma(f_naziv,grad_id) VALUES('Graz_firma_1',12)
INSERT INTO firma(f_naziv,grad_id) VALUES('Graz_firma_2',12)
INSERT INTO firma(f_naziv,grad_id) VALUES('Graz_firma_3',12)

---radnici
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Ana','Anic',12345678910,'2000-01-03')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Petar','Petric',12345678911,'1987-03-12')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Mate','Matic',12345678912,'1999-11-22')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Tea','Anic',12345678913,'2003-11-04')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Ante','Antic',12345678914,'1985-04-22')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Luka','Maric',12345678915,'1997-02-02')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Miro','Pranjic',12345678916,'2002-06-04')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Luka','Petric',12345678917,'1978-03-25')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Ema','Vranjac',12345678918,'1989-12-22')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Lea','Tanic',12345678919,'1990-01-03')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Stipe','Stipic',12345678920,'1997-07-15')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Niko','Mihic',12345678921,'1995-09-13')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Dea','Trubic',12345678922,'2005-08-13')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Petra','Antonic',12345678923,'1999-04-23')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Luka','Martinovic',12345678924,'1989-12-07')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Nika','Matejevic',12345678925,'2003-01-13')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Martin','Anic',12345678926,'1978-05-12')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Marin','Marikovic',12345678927,'1996-03-12')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Jure','Matejevic',12345678928,'2001-07-08')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Linda','Braja',12345678929,'1987-06-27')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Branko','Trubic',12345678930,'1993-08-28')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Matej','Rolak',12345678931,'2002-05-05')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Petra','Rolak',12345678932,'1982-03-15')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Vinko','Dimic',12345678933,'1992-07-22')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Marko','Viksic',12345678934,'2000-04-21')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Brane','Branic',12345678935,'1991-06-21')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Marko','Matic',12345678936,'1985-12-12')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Branka','Nekol',12345678937,'2003-05-07')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Stipe','Braja',12345678938,'1987-05-07')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Niksa','Niksic',12345678939,'1995-05-07')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Mirko','Mirk',12345678940,'2001-01-05')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Ante','Prez',12345678941,'1979-05-15')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Milica','Livic',12345678942,'1986-02-21')

INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Tina','Tinic',12345678943,'2002-08-16')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Emanuel','Emanulic',12345678944,'1989-06-15')
INSERT INTO radnik(ime,prezime,oib,datum_rodenja) VALUES('Maja','Branic',12345678945,'1999-11-27')

---funkcije radnika

INSERT INTO funkcija(titula) VALUES('Zaprimatelj ambalaze')
INSERT INTO funkcija(titula) VALUES('Vozac')
INSERT INTO funkcija(titula) VALUES('Reciklazni radnik')

---radnik firma funkcija

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',1,1,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',2,2,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',3,3,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',4,4,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',5,5,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',6,6,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',7,7,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',8,8,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',9,9,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',10,10,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',11,11,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',12,12,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',13,13,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',14,14,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',15,15,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',16,16,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',17,17,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',18,18,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',19,19,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',20,20,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',21,21,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',22,22,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',23,23,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',24,24,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',25,25,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',26,26,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',27,27,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',28,28,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',29,29,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',30,30,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',31,31,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',32,32,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',33,33,3)

INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',34,34,1)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',35,35,2)
INSERT INTO radnik_firma_funkcija(datum_pocetka_rada,radnik_id,firma_id,funkcija_id) VALUES('2023-05-01',36,36,3)

---tok
BEGIN TRANSACTION;
DECLARE @i INT
SET @i=1
WHILE(@i<=300)
BEGIN
INSERT INTO tok(datumi_id) VALUES(@i)
SET @i=@i+1
END

select * from tok --provjera
---
COMMIT TRANSACTION

ROLLBACK TRANSACTION
---
