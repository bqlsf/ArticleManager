SELECT articles.nom, c.nom AS categories
FROM articles
INNER JOIN categories AS c ON articles.categorie_id = c.id;

SELECT * FROM articles 
INNER JOIN categories ON articles.categorie_id = categories.id
WHERE categories.nom = 'clavier';

SELECT * FROM articles WHERE articles.prix >= 100 AND articles.prix <= 500;

SELECT * FROM articles
WHERE quantite = 0;

SELECT * FROM articles
WHERE nom LIKE '%sam%';

SELECT * FROM articles
ORDER BY prix DESC
LIMIT 5;

SELECT c.nom, COUNT(a.id)
FROM categories AS c
LEFT JOIN articles AS a ON 
a.categorie_id = c.id
GROUP BY c.id, c.nom;

SELECT c.nom ,ROUND(AVG(a.prix),3)
FROM articles AS a
INNER JOIN categories AS c 
ON a.categorie_id = c.id
GROUP BY c.nom;

SELECT c.nom, SUM(a.quantite * a.prix)
FROM articles AS a
INNER JOIN categories AS c
ON a.categorie_id = a.id
GROUP BY c.nom;

SELECT c.nom, COUNT(a.id)
FROM categories AS c
INNER JOIN articles AS a ON a.categorie_id = c.id
GROUP BY c.nom 
HAVING COUNT(a.id) > 3;