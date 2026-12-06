# Auftrag speichern

Validierung der Eingaben, Prüfung der Auftragsreferenz, Berechnung der Gesamtbeträge und Speicherung des Auftrags mit seinen Positionen.

## Originalcode (WinDev 25 / WLanguage)

Vom Entwickler bereitgestellter Ereigniscode aus dem Projekt. Die französischen Kommentare und die Programmlogik wurden beibehalten; Leerzeilen wurden zur Lesbarkeit reduziert. Der Ausschnitt benötigt die zugehörigen Fenster, Steuerelemente und Datenbankdateien und ist nicht eigenständig ausführbar.

```text
// contrôlez si les champs est vide
SI SAI_Reference_cmd = "" ALORS
	Info("Saisie la Référence de la commande ")
	RepriseSaisie(SAI_Reference_cmd)
FIN
SI SAI_id_client = "" ALORS
	Info("choisie un client ")
	Ouvre(FEN_tableaux_de_client)
FIN
SI SAI_Date < DateSys() ALORS
	Info ("la date est incorrect ")
	RepriseSaisie(SAI_Date)
FIN
SI TableOccurrence(TABLE_cmd_commande) = 0 ALORS
	Info("Ajouter les produits commandée ")
	RepriseSaisie(SAI_prd)
FIN

// contrôlez si la reference existe deja 
SI HLitRecherchePremier(COMMANDE,Reference_COMMANDE,SAI_Reference_cmd)=Vrai ALORS
	Erreur("cette Reference et déjà Utiliser ")
	RepriseSaisie(SAI_Reference_cmd)
FIN

// pour calculer les montant ht , TVA , ttc 
totalht , totaltva , totalttc  est un réel
totalht =  0 
totaltva =  0 
totalttc =  0 

POUR TOUT LIGNE DE TABLE_cmd_commande
	totalht += TABLE_cmd_commande.COL_Total_HT
	totaltva += TABLE_cmd_commande.COL_TVA
FIN
totalttc = totalht + totaltva

// pour ajouter les info sur le fichier commande  
sMode est un chaîne 
SI COMBO_Mode_de_paiement..Valeur = 1 ALORS
	sMode = "Chèques"
SINON
	SI COMBO_Mode_de_paiement..Valeur = 2 ALORS
		sMode = "Virement bancaire"
	SINON
		SI COMBO_Mode_de_paiement..Valeur = 3 ALORS
			sMode = "Espèces"
		FIN
	FIN
FIN
COMMANDE.Mode_de_paiment = sMode
COMMANDE.Reference_COMMANDE = SAI_Reference_cmd
COMMANDE.Nom_Prenom_client = SAI_Client
COMMANDE.Date_COMMANDE = SAI_Date
COMMANDE.Etat_COMMANDE = "En attende"
COMMANDE.ID_CLIENT = SAI_id_client
COMMANDE.ID_UTILISATEUR = id 
COMMANDE.Total_ht_COMMANDE = totalht
COMMANDE.Total_tva_COMMANDE = totaltva
COMMANDE.Total_ttc_COMMANDE = totalttc
HAjoute(COMMANDE)

// pour ajouter les info sur le fichier linge commande 
POUR nLigne = 1 À TableOccurrence(TABLE_cmd_commande)
	TableSelectPlus(TABLE_cmd_commande,nLigne)
    Ligne_des_commandes.ID_COMMANDE = COMMANDE.ID_COMMANDE
    Ligne_des_commandes.ID_PRODUIT = TABLE_cmd_commande.COL_IDProduit
    Ligne_des_commandes.Prix_Ligne_des_commandes = TABLE_cmd_commande.COL_Prix_HT
    Ligne_des_commandes.Quantite_Ligne_des_commandes = TABLE_cmd_commande.COL_Qté
    Ligne_des_commandes.Montant_total_Ligne_des_commandes = TABLE_cmd_commande.COL_Qté * TABLE_cmd_commande.COL_Prix_HT
    HAjoute(Ligne_des_commandes)
FIN

Ferme()
```

## Ansatzpunkte zur Weiterentwicklung

Für eine robuste Weiterentwicklung wären Transaktionen für Auftrag und Positionen, die Prüfung der Rückgabewerte von HAjoute sowie eine eindeutige Datenbankbedingung für die Auftragsreferenz sinnvoll. Geldbeträge sollten mit geeigneten Dezimaltypen verarbeitet werden.

Diese Hinweise sind eine nachträgliche technische Bewertung, keine bereits implementierten Änderungen. Der Code wurde nicht ausgeführt.
