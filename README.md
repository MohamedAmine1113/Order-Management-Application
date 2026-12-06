# Order Management Application

**Desktop-Anwendung zur Auftragsverwaltung | WinDev 25 · WLanguage · HFSQL**

## Projektübersicht

Dieses Projekt ist eine Desktop-Anwendung zur Verwaltung betrieblicher Geschäftsprozesse. Ziel ist es, Kunden, Produkte, Aufträge und Rechnungen in einer zentralen Anwendung zu verwalten und wiederkehrende Arbeitsschritte zu vereinfachen.

## Funktionen

- Dashboard zur Übersicht über Geschäftsdaten
- Benutzeranmeldung und Benutzerverwaltung
- Kunden- und Produktverwaltung
- Auftragserfassung und Auftragsverwaltung
- Verwaltung von Lagerbeständen
- Rechnungserstellung und Rechnungsdruck
- Suche und Auswertung von Aufträgen nach Zeitraum
- Datenbankgestützte Erfassung, Anzeige, Bearbeitung und Löschung von Datensätzen (CRUD)

## Technologien

| Technologie | Einsatz |
| --- | --- |
| WinDev 25 | Entwicklungsumgebung und Desktop-Oberflächen |
| WLanguage | Anwendungslogik |
| HFSQL | Relationale Datenhaltung |
| WinDev Reports | Rechnungslayout und Berichtserstellung |

## Technischer Aufbau

Die Anwendung verbindet grafische Benutzeroberflächen mit Geschäftslogik und einer HFSQL-Datenbank. Zu den zentralen Datenbereichen gehören Kunden, Aufträge, Auftragspositionen, Produkte und Benutzer.

## Screenshots und Datenbankmodell

Die folgenden Abbildungen dokumentieren die französischsprachige Benutzeroberfläche und das Datenbankmodell. Durch Anklicken lässt sich die jeweilige Abbildung in Originalgröße öffnen.

### Anmeldung

<a href="ScreenShots/Gestion%20des%20commandes%20%E2%80%93%20Login%20Dashboard.png"><img src="ScreenShots/Gestion%20des%20commandes%20%E2%80%93%20Login%20Dashboard.png" alt="Anmeldung" width="480"></a>

### Dashboard und Kennzahlen

<a href="ScreenShots/French%20Dashboard%20UI%20with%20KPI%20Cards-1.png"><img src="ScreenShots/French%20Dashboard%20UI%20with%20KPI%20Cards-1.png" alt="Dashboard und Kennzahlen" width="480"></a>

### Kundenverwaltung

<a href="ScreenShots/Liste%20des%20clients%20moderne%20en%20fran%C3%A7ais-2.png"><img src="ScreenShots/Liste%20des%20clients%20moderne%20en%20fran%C3%A7ais-2.png" alt="Kundenverwaltung" width="480"></a>

### Produktverwaltung

<a href="ScreenShots/Interface%20de%20gestion%20des%20produits%F1%B9%9A%8App-3.png"><img src="ScreenShots/Interface%20de%20gestion%20des%20produits%F1%B9%9A%8App-3.png" alt="Produktverwaltung" width="480"></a>

### Auftragsverwaltung

<a href="ScreenShots/French%20Order%20Management%20Dashboard-4.png"><img src="ScreenShots/French%20Order%20Management%20Dashboard-4.png" alt="Auftragsverwaltung" width="480"></a>

### Benutzerprofil

<a href="ScreenShots/Info%20Utilisateur%20Profile%20Dashboard-5.png"><img src="ScreenShots/Info%20Utilisateur%20Profile%20Dashboard-5.png" alt="Benutzerprofil" width="480"></a>

### Datenbankmodell (ER-Diagramm)

<a href="ScreenShots/ER%20Database%20Relationship%20Diagram.png"><img src="ScreenShots/ER%20Database%20Relationship%20Diagram.png" alt="Datenbankmodell (ER-Diagramm)" width="600"></a>

## Datenbankstruktur und SQL-Code

Das ursprüngliche Datenbankschema ist unter [Database/schema.sql](Database/schema.sql) verfügbar. Es handelt sich um einen am 03.06.2024 von WinDev generierten SQL-Export für Microsoft Access, nicht um ein direkt getestetes HFSQL-Installationsskript.

### Tabellen

| Tabelle | Bedeutung |
| --- | --- |
| CLIENT | Kunden |
| COMMANDE | Aufträge |
| Ligne_des_commandes | Auftragspositionen |
| PRODUIT | Produkte und Lagerbestand |
| UTILISATEUR | Benutzer |
| Livreur | Lieferpersonal |

Das Schema enthält sechs Tabellen und sieben Fremdschlüsselbeziehungen sowie Indizes und Eindeutigkeitsbedingungen.

### Beispiel einer Fremdschlüsselbeziehung

```sql
ALTER TABLE [COMMANDE] ADD FOREIGN KEY ([ID_CLIENT]) REFERENCES [CLIENT] ([ID_CLIENT]);
```

Diese Beziehung verknüpft Aufträge mit Kunden. Die veröffentlichte Datei enthält ausschließlich die Datenbankdefinition, keine Kundendatensätze oder Passwortwerte. Für einen produktiven Einsatz sollten unter anderem Passwort-Hashing, geeignete Dezimaltypen für Geldbeträge und die Kompatibilität der Schlüsseltypen geprüft werden.

## WLanguage-Codebeispiele

Die folgenden Originalausschnitte dokumentieren die Anwendungslogik in WinDev 25. Die französischen Bezeichner und Kommentare bleiben erhalten; die Funktionsbeschreibungen und Hinweise zur Weiterentwicklung sind auf Deutsch.

| Codebeispiel | Inhalt |
| --- | --- |
| [Auftrag speichern](Code-Examples/save-order.md) | Validierung, Duplikatprüfung, Mehrwertsteuer, Zahlungsart und HFSQL-Datenspeicherung |
| [Auftragsposition hinzufügen](Code-Examples/add-order-item.md) | Produkt- und Mengenprüfung, Preisberechnung, Lagerbestandsänderung |
| [Auftragsposition entfernen](Code-Examples/remove-order-item.md) | Bestätigungsdialog, Bestandsrückbuchung und Tabellenoperationen |

Die Ausschnitte sind nicht eigenständig ausführbar und wurden nicht zur Laufzeit getestet. Die jeweiligen Dokumente enthalten auch mögliche Verbesserungen für Fehlerbehandlung, Transaktionen und Datenintegrität.

## Ausführung

Für die Bearbeitung des ursprünglichen Projekts wird WinDev 25 mit HFSQL benötigt. Eine öffentlich ausführbare Version sowie eine vollständige Installationsanleitung werden derzeit nicht bereitgestellt. Dieses Repository dient zunächst der Projektdokumentation.

## Lernziele und Erfahrungen

- Entwicklung grafischer Desktop-Anwendungen
- Modellierung relationaler Datenbanken
- Umsetzung von CRUD-Funktionen und Geschäftsprozessen
- Gestaltung von Benutzeroberflächen
- Erstellung datenbankgestützter Berichte

## Entwickler

**Mohamed Amine Bahmane**

Interessen: Anwendungsentwicklung, Webentwicklung und Prozessautomatisierung.

- [GitHub-Profil](https://github.com/MohamedAmine1113)
- [Portfolio](https://mohamedaminebahmane.tech/)
