CREATE VIEW v_firme_radnici
AS
SELECT f.f_naziv, g.g_naziv, r.prezime, fu.titula
FROM firma f INNER JOIN grad g ON f.grad_id=g.grad_id
INNER JOIN radnik_firma_funkcija rff ON rff.firma_id=f.firma_id
INNER JOIN radnik r ON rff.radnik_id=r.radnik_id
INNER JOIN funkcija fu ON rff.funkcija_id=fu.funkcija_id

CREATE VIEW v_firme_jedinice
AS
SELECT f.f_naziv, tf.uloga, mt.br_jedinica, m.tip
FROM firma f INNER JOIN tok_firma tf ON f.firma_id=tf.firma_id
INNER JOIN tok t ON tf.tok_id=t.tok_id
INNER JOIN materijal_tok mt ON t.tok_id=mt.tok_id
INNER JOIN materijal m ON mt.materijal_id=m.materijal_id

CREATE TABLE brisanje_toka(
    tok_del_id INT IDENTITY PRIMARY KEY,
    tok_firm_id INT NOT NULL,
	tok_id INT NOT NULL,
	firma_id INT NOT NULL,
    uloga VARCHAR(50) NOT NULL,
    dat_brisanja DATETIME NOT NULL
);

CREATE TRIGGER trg_aft_del_firmatok
ON tok_firma
AFTER DELETE
AS
BEGIN
INSERT INTO 
brisanje_toka
(tok_firm_id, tok_id, firma_id, uloga, dat_brisanja) 
(SELECT d.tok_firm_id, d.tok_id, d.firma_id, d.uloga, GETDATE() FROM deleted d)
END

CREATE TABLE brisanje_mat_tok(
    mat_tok_del_id INT IDENTITY PRIMARY KEY,
    mat_tok_id INT NOT NULL,
	materijal_id INT NOT NULL,
	tok_id INT NOT NULL,
    br_jedinica INT,
	cijena_po_jed DECIMAL(4,2),
    dat_brisanja DATETIME NOT NULL
);

CREATE TRIGGER trg_aft_del_mattok
ON materijal_tok
AFTER DELETE
AS
BEGIN
INSERT INTO 
brisanje_mat_tok
(mat_tok_id, materijal_id, tok_id, br_jedinica, cijena_po_jed, dat_brisanja) 
(SELECT d.mat_tok_id, d.materijal_id, d.tok_id, d.br_jedinica, d.cijena_po_jed, GETDATE() FROM deleted d)
END