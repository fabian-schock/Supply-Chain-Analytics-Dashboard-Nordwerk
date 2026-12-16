# Nordwerk Components GmbH – Supply Chain Analytics

## Ausgangslage
Du bist Junior Business Analyst bei einem fiktiven mittelständischen Hersteller.
Die Geschäftsführung möchte Lieferperformance, Beschaffung und Lager besser verstehen.

## Zeitraum und Umfang
- Zeitraum: 01.01.2025 bis 30.11.2026 (je nach Tabelle)
- 12 Lieferanten, 40 Produkte
- 520 Bestellungen mit mehreren Bestellpositionen
- Teillieferungen sind enthalten
- Lagerbewegungen enthalten Anfangsbestand, Wareneingänge und Produktionsverbrauch

Alle Daten sind synthetisch und ausschließlich für Übungszwecke erstellt.

## Dateien
- `nordwerk_supply_chain.db`: fertige SQLite-Datenbank
- `*.csv`: einzelne Tabellen zum Import in Power BI oder SQL

## Wichtige Definitionen
- Eine Bestellposition gilt erst als vollständig geliefert, wenn die Summe ihrer Liefermengen mindestens der Bestellmenge entspricht.
- Bei Teillieferungen ist das finale Lieferdatum das Datum der letzten Teillieferung.
- Verspätung in Tagen = finales Lieferdatum minus zugesagtes Lieferdatum. Positive Werte sind verspätet; 0 oder negativ ist pünktlich.
- Lagerbestand = Anfangsbestand + Wareneingänge - Verbrauch. Verbrauchsmengen sind in `inventory_movements.quantity` bereits negativ gespeichert.

## Aufgaben

### Phase 1 – Daten verstehen & SQL Analyse
1. Öffne alle Tabellen und prüfe Datentypen, fehlende Werte und Dubletten.
2. Ermittle Anzahl Lieferanten, Produkte, Bestellungen und Bestellpositionen.
3. Finde die fünf Lieferanten mit dem höchsten Einkaufsvolumen.
4. Ermittle, wie viele Bestellpositionen Teillieferungen enthalten.
5. Prüfe, ob jede Bestellposition vollständig geliefert wurde.
6. Verbinde Bestellungen, Lieferanten, Bestellpositionen und Produkte mit JOIN.
7. Berechne je Bestellposition das finale Lieferdatum und die Verspätung.
8. Ermittle die zehn Produkte mit dem höchsten Verbrauch.
9. Berechne den kumulierten Lagerbestand je Produkt mit einer Window Function.
10. Finde Produkte, deren Bestand unter dem Meldebestand liegt.

### Phase 3 – Power BI
1. Importiere die CSV-Dateien und prüfe die Datentypen in Power Query.
2. Erstelle das Datenmodell anhand der Beziehungen oben. Vermeide nach Möglichkeit direkte Viele-zu-viele-Beziehungen.
3. Erstelle eine Datumstabelle und verknüpfe sie zunächst mit dem Bestelldatum. Weitere Datumsrollen können später ergänzt werden.
4. Erstelle mindestens diese Kennzahlen:
   - Einkaufsvolumen (€)
   - Anzahl Bestellungen
   - durchschnittliche Lieferzeit (Tage)
   - Pünktlichkeitsquote (%)
   - durchschnittliche Verspätung (Tage)
   - aktueller Lagerbestand
   - Verbrauchsmenge
   - Lagerumschlag
5. Baue drei Berichtsseiten:
   - **Management Overview:** KPIs, Einkaufsvolumen im Zeitverlauf, Lieferperformance.
   - **Supplier Performance:** Lieferantenvergleich, Pünktlichkeitsquote, Verspätung, Einkaufsvolumen.
   - **Inventory & Bottlenecks:** Bestände, Meldebestand, Verbrauch, kritische Produkte.
6. Ergänze Slicer für Zeitraum oder Produktkategorie.

### Phase 4 – Business-Empfehlungen
1. Identifiziere zwei Lieferanten, bei denen eine Maßnahme sinnvoll wäre. Begründe die Priorisierung mit Daten.
2. Identifiziere Produkte mit erhöhtem Engpassrisiko.
3. Schlage konkrete Maßnahmen vor (z.B. Sicherheitsbestand anpassen, Zweitlieferant aufbauen, Bestellrhythmus ändern).

## Abgabe / Ergebnis
Ein Power-BI-Bericht mit drei Seiten, eine SQL-Datei mit deinen eigenen Abfragen und eine kurze Management-Zusammenfassung (max. 1 Seite).
