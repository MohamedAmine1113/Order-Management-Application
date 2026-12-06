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

Die folgenden Abbildungen dokumentieren die französischsprachige Benutzeroberfläche und das Datenbankmodell.

### Anmeldung

![Anmeldung](ScreenShots/Gestion%20des%20commandes%20%E2%80%93%20Login%20Dashboard.png)

### Dashboard und Kennzahlen

![Dashboard und Kennzahlen](ScreenShots/French%20Dashboard%20UI%20with%20KPI%20Cards-1.png)

### Kundenverwaltung

![Kundenverwaltung](ScreenShots/Liste%20des%20clients%20moderne%20en%20fran%C3%A7ais-2.png)

### Produktverwaltung

![Produktverwaltung](ScreenShots/Interface%20de%20gestion%20des%20produits%F1%B9%9A%8App-3.png)

### Auftragsverwaltung

![Auftragsverwaltung](ScreenShots/French%20Order%20Management%20Dashboard-4.png)

### Benutzerprofil

![Benutzerprofil](ScreenShots/Info%20Utilisateur%20Profile%20Dashboard-5.png)

### Datenbankmodell (ER-Diagramm)

![Datenbankmodell (ER-Diagramm)](ScreenShots/ER%20Database%20Relationship%20Diagram.png)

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
