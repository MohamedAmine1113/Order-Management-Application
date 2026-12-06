# Auftragsposition hinzufügen

Prüfung von Produktauswahl und Menge, Duplikatprüfung, Berechnung der Positionsbeträge und Aktualisierung des Lagerbestands.

## Originalcode (WinDev 25 / WLanguage)

Vom Entwickler bereitgestellter Ereigniscode aus dem Projekt. Die französischen Kommentare und die Programmlogik wurden beibehalten; Leerzeilen wurden zur Lesbarkeit reduziert. Der Ausschnitt benötigt die zugehörigen Fenster, Steuerelemente und Datenbankdateien und ist nicht eigenständig ausführbar.

```text
SI SAI_id_produit = "" ALORS
	Info("choisie un produit ")
	RETOUR
FIN

SI SAI_Qté_commandée = 0 ALORS
	Info("saisie la Quantité ")
	RepriseSaisie(SAI_Qté_commandée)
FIN

SI SAI_Qté_commandée > TABLE_produit.COL_Qté_Stock ALORS
	Info("la Quantité commandée n'est pas disponible sur le stock ")
	RepriseSaisie(SAI_Qté_commandée)
FIN

// pour la recherche 
r est un entier
r=TableCherche(COL_IDProduit,SAI_id_produit)
SI r >-1 ALORS
	Erreur("ce produit existe déjà")
	RETOUR
FIN

// pour ajouter les info sur le tableau 
//pour les calcules
xTva , xTotalht est un numérique
xTva = (SAI_Qté_commandée*SAI_Prixht*SAI_taux_tva)/100
xTotalht = SAI_Qté_commandée*SAI_Prixht

TableAjouteLigne(TABLE_cmd_commande,SAI_id_produit,SAI_prd,SAI_Qté_commandée,SAI_Prixht,xTva,xTotalht)

// cette boucle il faire la qte de stock mois la qte commande
POUR nLigne = i À TableOccurrence(TABLE_cmd_commande)
	TableSelectPlus(TABLE_cmd_commande,nLigne)
	HLitRecherchePremier(PRODUIT,ID_PRODUIT,TABLE_cmd_commande.COL_IDProduit) 
	SI HTrouve(PRODUIT)  ALORS
		PRODUIT.qte_stock -= TABLE_cmd_commande.COL_Qté 
		HModifie(PRODUIT) 
		TableAffiche(TABLE_produit,taInit)
	FIN
	// contour de les ligne
	i+=1
FIN

GR_info_prd	= ""
SAI_Qté_commandée= 0
```

## Ansatzpunkte zur Weiterentwicklung

Die Menge sollte strikt positiv sein. Die Bestandsprüfung und -änderung sollten atomar erfolgen; bei einem abgebrochenen Auftrag muss eine vorzeitige Bestandsänderung rückgängig gemacht werden. Die Initialisierung und Verwendung von i muss im Fensterkontext geprüft werden.

Diese Hinweise sind eine nachträgliche technische Bewertung, keine bereits implementierten Änderungen. Der Code wurde nicht ausgeführt.
