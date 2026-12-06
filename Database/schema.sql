-- Script généré par WINDEV le 03/06/2024 01:14:53
-- Tables de l'analyse MON_PROJET_DE_GESTION_COMMANDE.wda
-- pour Access

-- Création de la table CLIENT
CREATE TABLE [CLIENT] (
-- AVERTISSEMENT : Le type de la colonne 'ID_CLIENT' a été réduit d'entier sur 8 à entier sur 4 afin de gérer la propriété 'AUTOINCREMENT'
    [ID_CLIENT] AUTOINCREMENT  PRIMARY KEY ,
    [Nom_CLIENT] VARCHAR(50) ,
    [Prenom_CLIENT] VARCHAR(50) ,
    [Adress_CLIENT] VARCHAR(200) ,
    [Tele_CLIENT] VARCHAR(50)  UNIQUE ,
    [Email_CLIENT] VARCHAR(100) ,
    [ID_UTILISATEUR] NUMERIC(10,0) ,
    [genre_client] VARCHAR(50) );
CREATE INDEX [WDIDX_CLIENT_ID_UTILISATEUR] ON [CLIENT] ([ID_UTILISATEUR]);

-- Création de la table COMMANDE
CREATE TABLE [COMMANDE] (
-- AVERTISSEMENT : Le type de la colonne 'ID_COMMANDE' a été réduit d'entier sur 8 à entier sur 4 afin de gérer la propriété 'AUTOINCREMENT'
    [ID_COMMANDE] AUTOINCREMENT  PRIMARY KEY ,
    [Date_COMMANDE] DATETIME ,
    [Nom_Prenom_client] VARCHAR(50) ,
    [Reference_COMMANDE] VARCHAR(50) ,
    [Total_ht_COMMANDE] FLOAT ,
    [Total_tva_COMMANDE] REAL ,
    [Total_ttc_COMMANDE] FLOAT ,
    [Etat_COMMANDE] VARCHAR(50) ,
    [ID_CLIENT] NUMERIC(19,0) ,
    [ID_UTILISATEUR] NUMERIC(10,0) ,
    [Date_livrison] DATETIME ,
    [IDLivreur] NUMERIC(19,0) );
CREATE INDEX [WDIDX_COMMANDE_Reference_COMMANDE] ON [COMMANDE] ([Reference_COMMANDE]);
CREATE INDEX [WDIDX_COMMANDE_ID_CLIENT] ON [COMMANDE] ([ID_CLIENT]);
CREATE INDEX [WDIDX_COMMANDE_ID_UTILISATEUR] ON [COMMANDE] ([ID_UTILISATEUR]);
CREATE INDEX [WDIDX_COMMANDE_IDLivreur] ON [COMMANDE] ([IDLivreur]);

-- Création de la table Ligne_des_commandes
CREATE TABLE [Ligne_des_commandes] (
    [Prix_Ligne_des_commandes] FLOAT ,
    [Quantite_Ligne_des_commandes] NUMERIC(10,0) ,
    [Montant_total_Ligne_des_commandes] REAL ,
    [ID_COMMANDE] NUMERIC(19,0) ,
    [ID_PRODUIT] NUMERIC(19,0) );
CREATE INDEX [WDIDX_Ligne_des_commandes_ID_COMMANDE] ON [Ligne_des_commandes] ([ID_COMMANDE]);
CREATE INDEX [WDIDX_Ligne_des_commandes_ID_PRODUIT] ON [Ligne_des_commandes] ([ID_PRODUIT]);

-- Création de la table Livreur
CREATE TABLE [Livreur] (
-- AVERTISSEMENT : Le type de la colonne 'IDLivreur' a été réduit d'entier sur 8 à entier sur 4 afin de gérer la propriété 'AUTOINCREMENT'
    [IDLivreur] AUTOINCREMENT  PRIMARY KEY ,
    [nom_livr] VARCHAR(50) ,
    [prenom_livre] VARCHAR(50) ,
    [tele_livre] VARCHAR(50) ,
    [genre_livre] VARCHAR(50) ,
    [Mot_de_passe_livre] VARCHAR(50) );

-- Création de la table PRODUIT
CREATE TABLE [PRODUIT] (
-- AVERTISSEMENT : Le type de la colonne 'ID_PRODUIT' a été réduit d'entier sur 8 à entier sur 4 afin de gérer la propriété 'AUTOINCREMENT'
    [ID_PRODUIT] AUTOINCREMENT  PRIMARY KEY ,
    [Description_PRODUIT] VARCHAR(100) ,
    [Reference_PRODUIT] VARCHAR(50) ,
    [libelle_PRODUIT] VARCHAR(100) ,
    [Prix_ht_PRODUIT] FLOAT ,
    [tva_PRODUIT] FLOAT ,
    [ID_UTILISATEUR] NUMERIC(10,0) ,
    [qte_stock] NUMERIC(10,0) );
CREATE INDEX [WDIDX_PRODUIT_Reference_PRODUIT] ON [PRODUIT] ([Reference_PRODUIT]);
CREATE INDEX [WDIDX_PRODUIT_ID_UTILISATEUR] ON [PRODUIT] ([ID_UTILISATEUR]);

-- Création de la table UTILISATEUR
CREATE TABLE [UTILISATEUR] (
    [ID_UTILISATEUR] NUMERIC(10,0)  NOT NULL  UNIQUE ,
    [Nom_Prenom_UTILISATEUR] VARCHAR(100) ,
    [Adress_UTILISATEUR] VARCHAR(100) ,
    [Tele_UTILISATEUR] INTEGER ,
    [Ville_UTILISATEUR] VARCHAR(100) ,
    [Genre_UTILISATEUR] VARCHAR(50) ,
    [Mot_de_passe_UTILISATEUR] VARCHAR(100) ,
    [Email_UTILISATEUR] VARCHAR(100) ,
    [Image] LONGBINARY ,
    [Login] VARCHAR(50) );
-- Contraintes d'intégrité

-- AVERTISSEMENT : la clé reliée 'ID_CLIENT' a été réduite d'entier sur 8 à entier sur 4 afin de respecter la contrainte d'intégrité avec 'CLIENT.ID_CLIENT'
ALTER TABLE [COMMANDE] ALTER COLUMN [ID_CLIENT] INTEGER ;
ALTER TABLE [COMMANDE] ADD FOREIGN KEY ([ID_CLIENT]) REFERENCES [CLIENT] ([ID_CLIENT]);

-- AVERTISSEMENT : la clé reliée 'ID_COMMANDE' a été réduite d'entier sur 8 à entier sur 4 afin de respecter la contrainte d'intégrité avec 'COMMANDE.ID_COMMANDE'
ALTER TABLE [Ligne_des_commandes] ALTER COLUMN [ID_COMMANDE] INTEGER ;
ALTER TABLE [Ligne_des_commandes] ADD FOREIGN KEY ([ID_COMMANDE]) REFERENCES [COMMANDE] ([ID_COMMANDE]);

-- AVERTISSEMENT : la clé reliée 'ID_PRODUIT' a été réduite d'entier sur 8 à entier sur 4 afin de respecter la contrainte d'intégrité avec 'PRODUIT.ID_PRODUIT'
ALTER TABLE [Ligne_des_commandes] ALTER COLUMN [ID_PRODUIT] INTEGER ;
ALTER TABLE [Ligne_des_commandes] ADD FOREIGN KEY ([ID_PRODUIT]) REFERENCES [PRODUIT] ([ID_PRODUIT]);
ALTER TABLE [COMMANDE] ADD FOREIGN KEY ([ID_UTILISATEUR]) REFERENCES [UTILISATEUR] ([ID_UTILISATEUR]);
ALTER TABLE [CLIENT] ADD FOREIGN KEY ([ID_UTILISATEUR]) REFERENCES [UTILISATEUR] ([ID_UTILISATEUR]);
ALTER TABLE [PRODUIT] ADD FOREIGN KEY ([ID_UTILISATEUR]) REFERENCES [UTILISATEUR] ([ID_UTILISATEUR]);

-- AVERTISSEMENT : la clé reliée 'IDLivreur' a été réduite d'entier sur 8 à entier sur 4 afin de respecter la contrainte d'intégrité avec 'Livreur.IDLivreur'
ALTER TABLE [COMMANDE] ALTER COLUMN [IDLivreur] INTEGER ;
ALTER TABLE [COMMANDE] ADD FOREIGN KEY ([IDLivreur]) REFERENCES [Livreur] ([IDLivreur]);
