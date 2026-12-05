select * from firma 
where firma.f_naziv like '%_3%' 

UPDATE firma
SET f_naziv='Salzburg_firma_2'
WHERE firma_id=32

--nedovrseni tokovi
SELECT t.tok_id,d.datum_prikupljanja,d.datum_dostave 
FROM datumi d inner join tok t on t.datumi_id=d.datumi_id
WHERE d.datum_dostave IS NULL

--tokovi iz jedne drzave u drugu
SELECT tf1.tok_id,tf1.uloga,tf2.uloga,tf1.firma_id,d.d_naziv,dz.d_naziv FROM tok_firma tf1 INNER JOIN tok_firma tf2 ON tf1.tok_id=tf2.tok_id
INNER JOIN firma f ON tf1.firma_id=f.firma_id
INNER JOIN grad g ON f.grad_id=g.grad_id
INNER JOIN drzava d ON d.drzava_id=g.grad_id
INNER JOIN drzava dz ON dz.drzava_id=g.grad_id
WHERE tf1.uloga != tf2.uloga AND d.d_naziv != dz.d_naziv
GROUP BY tf1.tok_id,tf1.uloga,tf2.uloga,tf1.firma_id,d.d_naziv,dz.d_naziv

--update tok da bude gotov --273
SELECT * FROM datumi d INNER JOIN tok t ON d.datumi_id=t.datumi_id
WHERE t.tok_id=273

UPDATE datumi
SET datum_dostave='2023-05-10' 
WHERE datumi_id=(SELECT d.datumi_id FROM datumi d INNER JOIN tok t ON d.datumi_id=t.datumi_id
WHERE t.tok_id=273)

--brisanje
SELECT * FROM tok_firma
SELECT * FROM brisanje_toka

DELETE FROM tok_firma
WHERE tok_firm_id=706

SELECT * FROM materijal_tok
SELECT * FROM brisanje_mat_tok

DELETE FROM materijal_tok
WHERE mat_tok_id=358

SELECT * FROM v_firme_jedinice

SELECT * FROM v_firme_radnici

CREATE PROCEDURE najvece_zarade (@uloga VARCHAR(50), @redovi INT = 10) 
AS
BEGIN
SELECT t.tok_id, SUM(mt.br_jedinica*mt.cijena_po_jed) AS ukupna_vrijednost, f.firma_id, f.f_naziv 
FROM tok t INNER JOIN materijal_tok mt 
ON t.tok_id=mt.tok_id
INNER JOIN tok_firma tf ON t.tok_id=tf.tok_id
INNER JOIN firma f ON tf.firma_id=f.firma_id
WHERE tf.uloga LIKE '%'+@uloga+'%'
GROUP BY t.tok_id,f.firma_id,f.f_naziv
ORDER BY ukupna_vrijednost DESC
OFFSET 0 ROWS
FETCH NEXT @redovi ROWS ONLY
END

EXEC najvece_zarade 'Posiljatelj'

EXEC najvece_zarade 'Prijevoznik',5


ALTER PROCEDURE tipovi_jedinice (@yn VARCHAR(1)='N',@tip VARCHAR(50)='Staklo') 
AS
BEGIN
IF (@yn='N')
	SELECT * FROM v_firme_jedinice WHERE tip=@tip
ELSE 
	SELECT SUM(br_jedinica) AS broj_jedinica_ukupno,tip 
	FROM v_firme_jedinice WHERE tip=@tip GROUP BY tip
END

EXEC tipovi_jedinice

EXEC tipovi_jedinice Y,'KartonP'