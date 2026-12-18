# ArticleManager



# Gestion de Catalogue d'Articles

Ce projet vise à concevoir et développer une base de données relationnelle destinée à gérer un catalogue d’articles et leurs catégories.

L’objectif principal est de centraliser les données des articles, d’éviter les doublons, de garantir la cohérence des informations et de faciliter leur consultation grâce à des requêtes SQL efficaces.



##  Technologies utilisées

- **SGBD :** MySQL 

- **Environnement :** XAMPP

- **Éditeur de code :** Visual Studio Code

- **Langage :** SQL

- **Outil de gestion :** phpMyAdmin

##  Modélisation de la base de données

La base de données est structurée autour de deux tables principales : `categories` et `articles`.

##  Fonction
nalités réalisées

### Gestion des catégories

- Ajouter une nouvelle catégorie.

- Consulter les informations d’une catégorie.

- Modifier les données d’une catégorie.

- Supprimer une catégorie uniquement si elle ne contient aucun article.

### Gestion des articles

- Ajouter un nouvel article.

- Afficher les détails d’un article.

- Mettre à jour les informations d’un article.

- Supprimer un article.

- Associer un article à une catégorie existante.

### Requêtes SQL

Le projet inclut 10 requêtes SQL pour analyser et exploiter les données :

1. Afficher tous les articles avec leurs catégories respectives.

2. Récupérer les articles d’une catégorie spécifique.

3. Trouver les articles dont le prix se situe entre 100 et 500 DH.

4. Identifier les articles dont le stock est épuisé.

5. Rechercher un article par mot-clé dans son nom ou sa description.

6. Lister les cinq articles les plus chers.

7. Compter le nombre d’articles par catégorie.

8. Calculer le prix moyen des articles dans chaque catégorie.

9. Évaluer la valeur totale du stock par catégorie (prix unitaire × quantité).

10. Afficher les catégories qui regroupent plus de trois articles.



##  Structure du projet

catalogue_articles/

│
├── MCD.drawio
├── MLD.drawio
├── database.sql
├── requetes.sql
└── README.md



## Conclusion

Ce projet aboutit à la création d’une base de données bien structurée, fiable et prête à évoluer pour gérer un catalogue d’articles.

Il constitue une solide base pour un futur développement d’une application web de gestion commerciale.

Les compétences acquises sont directement applicables dans le domaine du développement de bases de données et de systèmes d’information.