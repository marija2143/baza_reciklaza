CREATE TABLE drzava (
drzava_id INT IDENTITY (1, 1) PRIMARY KEY,
d_naziv VARCHAR (50) UNIQUE NOT NULL 
);

CREATE TABLE grad (
grad_id INT IDENTITY (1, 1) PRIMARY KEY,
g_naziv VARCHAR (50) NOT NULL,
--fk drzava
drzava_id INT NOT NULL,
FOREIGN KEY (drzava_id) REFERENCES drzava (drzava_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE firma (
firma_id INT IDENTITY (1, 1) PRIMARY KEY,
f_naziv VARCHAR (100) NOT NULL,
--fk grad
grad_id INT NOT NULL,
FOREIGN KEY (grad_id) REFERENCES grad (grad_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE radnik (
radnik_id INT IDENTITY (1, 1) PRIMARY KEY,
ime VARCHAR (50) NOT NULL, 
prezime VARCHAR (50) NOT NULL,
oib BIGINT UNIQUE NOT NULL,
datum_rodenja DATE NOT NULL);

CREATE TABLE funkcija (
funkcija_id INT IDENTITY (1, 1) PRIMARY KEY,
titula VARCHAR (50) NOT NULL
);

CREATE TABLE radnik_firma_funkcija (
rad_fir_funkc_id INT IDENTITY (1, 1) PRIMARY KEY,
datum_pocetka_rada DATE NOT NULL,
datum_kraja_rada DATE,
--fk radnik firma funkcija
radnik_id INT NOT NULL,
FOREIGN KEY (radnik_id) REFERENCES radnik (radnik_id) ON DELETE CASCADE ON UPDATE CASCADE,
firma_id INT NOT NULL,
FOREIGN KEY (firma_id) REFERENCES firma (firma_id) ON DELETE CASCADE ON UPDATE CASCADE,
funkcija_id INT NOT NULL,
FOREIGN KEY (funkcija_id) REFERENCES funkcija (funkcija_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE datumi (
datumi_id INT IDENTITY (1, 1) PRIMARY KEY,
datum_prikupljanja DATE NOT NULL,
datum_dostave DATE
);

CREATE TABLE tok (
tok_id INT IDENTITY (1, 1) PRIMARY KEY,
--fk datumi
datumi_id INT NOT NULL,
FOREIGN KEY (datumi_id) REFERENCES datumi (datumi_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE tok_firma (
tok_firm_id INT IDENTITY (1, 1) PRIMARY KEY,
uloga VARCHAR (50) NOT NULL,
--fk firma tok
firma_id INT NOT NULL,
FOREIGN KEY (firma_id) REFERENCES firma (firma_id) ON DELETE CASCADE ON UPDATE CASCADE,
tok_id INT NOT NULL,
FOREIGN KEY (tok_id) REFERENCES tok (tok_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE materijal (
materijal_id INT IDENTITY (1, 1) PRIMARY KEY,
tip VARCHAR (15) UNIQUE,
kolicina SMALLINT
);

CREATE TABLE materijal_tok (
mat_tok_id INT IDENTITY (1, 1) PRIMARY KEY,
br_jedinica INT,
cijena_po_jed DECIMAL(4,2),
--fk materijal tok
materijal_id INT NOT NULL,
FOREIGN KEY (materijal_id) REFERENCES materijal (materijal_id) ON DELETE CASCADE ON UPDATE CASCADE,
tok_id INT NOT NULL,
FOREIGN KEY (tok_id) REFERENCES tok (tok_id) ON DELETE CASCADE ON UPDATE CASCADE
);
