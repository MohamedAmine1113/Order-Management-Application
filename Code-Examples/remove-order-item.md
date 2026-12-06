# Auftragsposition entfernen

Bestätigungsdialog, Suche des Produkts, Rückbuchung des Lagerbestands und Entfernen der Position aus der Tabelle.

## Originalcode (WinDev 25 / WLanguage)

Vom Entwickler bereitgestellter Ereigniscode aus dem Projekt. Die französischen Kommentare und die Programmlogik wurden beibehalten; Leerzeilen wurden zur Lesbarkeit reduziert. Der Ausschnitt benötigt die zugehörigen Fenster, Steuerelemente und Datenbankdateien und ist nicht eigenständig ausführbar.

```text
SI TableOccurrence(TABLE_cmd_commande)=0 ALORS
	Info("Le Tableaux est vide ")
	RETOUR
SINON
	SI OuiNon("Voulez-vous supprimer cette commande ")=Oui ALORS
		//  contour de les ligne
		i-=1
		
		// pour la recherche si la table est vide
		r est un entier
		r=TableCherche(TABLE_cmd_commande.COL_IDProduit,TABLE_produit.COL_id_produit)
		SI r <-1 ALORS
			Erreur("Aucun commande")
			RETOUR
		FIN
		
		// pour augmenter la qté
		HLitRecherchePremier(PRODUIT,ID_PRODUIT,TABLE_cmd_commande.COL_IDProduit) 
		SI HTrouve(PRODUIT)  ALORS
			PRODUIT.qte_stock += TABLE_cmd_commande.COL_Qté 
			HModifie(PRODUIT) 
			TableAffiche(TABLE_produit,taInit)
		FIN
		
		// pour supprime la commande
		TableSupprime(TABLE_cmd_commande)
	FIN
FIN
```

## Ansatzpunkte zur Weiterentwicklung

Die Bedingung r < -1 sollte anhand des Rückgabewerts von TableCherche geprüft werden. Die ausgewählte Position muss eindeutig ermittelt und erst nach erfolgreicher Rückbuchung entfernt werden.

Diese Hinweise sind eine nachträgliche technische Bewertung, keine bereits implementierten Änderungen. Der Code wurde nicht ausgeführt.
