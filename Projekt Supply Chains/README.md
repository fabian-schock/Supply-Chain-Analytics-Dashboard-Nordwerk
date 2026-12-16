# Nordwerk - Supply Chains



Dieses Projekt umfasst Aufgaben zur Supply-Chain-Analyse und Business Intelligence mit SQL und Power BI. Untersucht werden die Beschaffungsprozesse und Lagerbestände des fiktiven Unternehmens Nordwerk GmbH.







### Zielsetzung und methodisches Vorgehen



Ziel der Analyse war es, die Zuverlässigkeit der Zulieferer zu bewerten, die Lieferperformance zu vergleichen und potenzielle Risiken in der Lagerhaltung zu identifizieren. Darauf aufbauend sollten Ansatzpunkte zur Verbesserung der Beschaffungs- und Bestandsplanung abgeleitet werden.



Der ursprüngliche Datensatz (Datasets Given) sowie die Aufgabenstellung (**AUFGABEN.md**) wurden mithilfe generativer KI erstellt.



Die Auswertung erfolgte zunächst mit SQL (**SQL Answers.sql**). Dabei wurden die Tabellen suppliers, purchase\_orders, order\_lines und deliveries miteinander verknüpft, um Einkaufsvolumina, Liefertermine und tatsächliche Lieferverzögerungen auf Positionsebene zu untersuchen. Für die Lageranalyse wurden die Tabellen inventory\_movements und products verwendet. Mithilfe kumulierter Lagerbewegungen wurden Bestandsverläufe berechnet und mit den jeweiligen Meldebeständen verglichen.



Die aufbereiteten Ergebnisse wurden anschließend in Power BI visualisiert (**Nordwerk BI.pbix**). Das Dashboard umfasst eine Managementübersicht, einen Lieferantenvergleich sowie eine Analyse der Lagerbestände und potenzieller Engpässe.



Die SQL-Abfragen wurden weitgehend eigenständig entwickelt. Bei der Erstellung und Fehlerbehebung der DAX-Measures in Power BI wurde generative KI eingesetzt.







### **Datasets:**



**Bereitgestellte Ausgangsdaten – sechs Einzeltabellen:**



* purchase\_orders
* order\_lines
* products
* deliveries
* suppliers
* inventory\_movements



Die sechs Tabellen wurden in der SQLite-Datenbank **nordwerk\_supply\_chain.db** zusammengeführt.





**Selbst erstellte Auswertungsdatensätze:**



Die folgenden Datensätze wurden mithilfe eigener SQL-Abfragen erstellt und im Ordner Datasets Created exportiert:



* delay\_analysis.csv --> Verspätungen der Lieferanten
* cumulative\_stocks.csv --> Lagerbestände werden aus Zu- und Abgängen berechnet
* critical\_stocks.csv --> Produkte, deren Bestand unter dem Meldebestand liegt
* top10\_products\_usage.csv --> Produkte mit dem höchstem Verbrauch







### **Ergebnisse:**



Die Ergebnisse der Analyse, einschließlich der Bewertung der Lieferantenperformance, der Lagerbestandsentwicklung und daraus abgeleiteter Handlungsempfehlungen, sind im Dokument **Bericht.docx** zusammengefasst.



Das interaktive Power-BI-Dashboard ist in **Nordwerk BI.pbix** enthalten.

