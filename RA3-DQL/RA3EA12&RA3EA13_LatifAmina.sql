//--------- Ex12

/* 1. Mostra el nom de les empreses, les seves ciutats i les seves activitats, d'aquelles empreses
que generen residus amb el constituent amb codi 9912. Mostra el resultats ordenats pel nom
de l'empresa. (Utilitza la subconsulta).
El resultat mostra 15 files*/
SELECT ep.nom_empresa,ep,ciutat_empresa,ep.activitat
FROM empresaproductora ep
WHERE ep.nif_empresa In (
    SELECT DISTINCT rc.nif_empresa
    FROM residu_constituent rc
    WHERE rc.cod_constituent = 9912
) ORDER BY 1;

/* 2. Mostra el nom de l’empresa i la quantitat de residus de l’empresa productora que genera
més residus tóxics. (Utilitza la cláusula JOIN).
El resultat mostra 1 fila.*/
SELECT ep.nom_empresa, r.quantitat_residu
FROM empresaproductora ep
JOIN residu r ON r.nif_empresa=ep.nif_empresa
WHERE r.quantitat_residu = (
    SELECT max(r.quantitat_residu)
    FROM residu r
);

/* 3. Mostra per cada tipus de tractament, la quantitat màxima de residus traslladats i la quantitat
mínima. Has de mostrar la informació en tres columnes anomenades com "max_quantitat",
"min_quantitat" i "tractament". Mostra només els tractaments que la quantitat mínima sigui
més gran que 1, i ordena els resultats per tractament.
El resultat mostra 2 files*/
SELECT max(t.quantitat_trasllat) AS "max_quantitat",
    min(t.quantitat_trasllat) AS "min_quantitat",
    t.tractament AS "tractament"
FROM trasllat t
GROUP BY t.tractament
HAVING min(t.quantitat_trasllat) > 1
ORDER BY 3;

/* 4. Mostra els nom del destí com a "Destí", els nom de les ciutats de destí com a "Ciutat de
destí" de tots els trasllats que ha realitzat l'empresa transportista 'A-22300325' d'una distància
superior als 4297 kms. (Utilitza una subconsulta).
El resultat mostra 2 files*/
SELECT d.nom_desti AS "Destí",d.ciutat_desti AS "Ciutat de destí"
FROM desti d
WHERE d.cod_desti IN (
    SELECT tet.cod_desti
    FROM trasllat_empresatransport tet
    WHERE tet.kms > '4297' AND tet.nif_emptransport = 'A-22300325'
);

/* 5. Mostra els nom de l'empresa i el total de kilòmetres recorreguts per cada empresa de
transport de residus entre l’1 d’octubre del 2016 i el 30 de novembre del 2016. Mostra només
les empreses que han recorregut més de 3400 Km i ordena els resultats per total de
kilòmetres de forma descendent.
El resultat mostra 11 files*/
SELECT et.nom_emptransport, sum(tet.kms)
FROM empresatransportista et, trasllat_empresatransport tet
WHERE tet.nif_emptransport= et.nif_emptransport
    AND tet.data_enviament BETWEEN '2016-10-01' AND '2016-11-30'
GROUP BY et.nom_emptransport
HAVING sum(tet.kms) > '3400'
ORDER BY 2 DESC;