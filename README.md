# SAP RAP Online Shop – Business Events Demo

## 💡 Über das Projekt

Bei diesem Projekt handelt es sich um eine moderne **SAP-Onlineshop-Anwendung**, entwickelt mit aktuellen SAP-Cloud-Technologien (**ABAP Cloud / RAP** und **SAP Fiori**). Über eine benutzerfreundliche Weboberfläche können Bestellungen angelegt, bearbeitet und gelöscht werden, wobei Bestellnummern und Lieferdaten automatisch berechnet werden.

### Der Mehrwert dahinter
Im Hintergrund nutzt die Anwendung eine **ereignisgesteuerte Architektur (Business Events)**. Sobald eine Bestellung erstellt, geändert oder gelöscht wird, löst das System automatisch ein Hintergrund-Ereignis aus, das die Daten in Echtzeit in einer zweiten Tabelle synchronisiert – ein zentrales Architekturprinzip moderner Unternehmenssoftware, um Geschäftsprozesse flexibel, entkoppelt und zuverlässig miteinander zu verknüpfen.

---

## 🚀 Technische Funktionen

* **Managed RAP Business Object (`ZR_ONLINESHOP_NEW`):**
  * Vollständige CRUD-Operationen (Anlegen, Lesen, Ändern, Löschen) inklusive Draft-Handling (`ZONLINESHOP_NEWD`).
  * Automatische Nummernvergabe (`OrderId`) und Datumsberechnung (`Creationdate`, `Deliverydate`) über Determinations.
  * Moderne `UTCLONG`-Zeitstempel für administrative Felder.
  * Erweiterbares Datenmodell und Verhalten (`extensible`).
* **Ereignisgesteuerte Architektur (`ZEH_ITEM_ORDERED`):**
  * Löst lokale Entity Events (`ItemIsOrdered`, `ItemIsUpdated`, `ItemIsDeleted`) während der Speichersequenz aus (`with additional save`).
  * Synchronisiert Bestelländerungen asynchron in einer zweiten Protokolltabelle (`ZITEMORDERED`).
* **Fiori Elements Benutzeroberfläche (`ZUI_ONLINESHOP_NEW`):**
  * OData V4 UI-Service mit Metadata Extensions (`ZC_ONLINESHOP_NEW`) für Tabellenspalten, Suchfilter und Detailseiten-Abschnitte (Facets).

---

## 🧱 Zentrale Repository-Objekte

| Objektname | Typ | Beschreibung |
| :--- | :--- | :--- |
| `ZONLINESHOP_NEW` | Datenbanktabelle | Haupttabelle zur Speicherung der Online-Bestellungen |
| `ZONLINESHOP_NEWD` | Datenbanktabelle | Draft-Tabelle für ungesicherte Entwürfe |
| `ZITEMORDERED` | Datenbanktabelle | Zieltabelle, die vom Event-Handler aktualisiert wird |
| `ZR_ONLINESHOP_NEW` | CDS View / BDEF | Root Interface View & Managed Behavior Definition |
| `ZC_ONLINESHOP_NEW` | CDS View / BDEF / DDLX | Projection View, Behavior Projection & UI-Metadaten |
| `ZA_ITEMORDERED` | Abstract Entity | Parameterstruktur für die Business Events |
| `ZBP_R_ONLINESHOP_NEW` | ABAP-Klasse | Behavior-Implementierung (Determinations, Berechtigungen, Event-Auslösung) |
| `ZEH_ITEM_ORDERED` | ABAP-Klasse | Event-Handler für `ItemIsOrdered`, `ItemIsUpdated` und `ItemIsDeleted` |
| `ZSB_ONLINESHOP_NEW` | Service Definition | Gibt die Projection View nach außen frei |
| `ZUI_ONLINESHOP_NEW` | Service Binding | OData V4 UI-Binding für die Fiori-Elements-Vorschau |

---

## 🛠️ Tech Stack

* **SAP BTP ABAP Environment / S/4HANA** (ABAP Cloud)
* **ABAP RAP** (Managed BO, Draft, Business Events)
* **CDS** (Views, Abstract Entities, Metadata Extensions)
* **OData V4 & SAP Fiori Elements**
* **abapGit** für die Versionskontrolle
