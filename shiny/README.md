# Wie viel Entlastung bleibt?

**Eine interaktive R-Shiny-App zur Gewerbesteueranrechnung**  
Aya Elsayed · Deutschland · Datenjahr 2022 · Tarifjahr 2025

Wie viel von der Entlastung durch einen um 500 € höheren Grundfreibetrag bleibt übrig, wenn sich zugleich die nutzbare Gewerbesteueranrechnung verringert? Die App zeigt drei Modellrechnungen für dieselben 420.222 Steuerfälle in zwei ausgewählten Einkommensklassen.

## Die drei Karten lesen

Der blaue Balken zeigt die gemeinsame Ausgangslage von **49,52 Mio. €** Tarifentlastung. Auf jeder Karte steht Grün für die verbleibende Entlastung und Orange für den Rückgang gegenüber dieser Ausgangslage. Ein Klick auf eine Karte zeigt die jeweilige Annahme und die Rechnung in Euro.

Die Karten unterscheiden sich darin, wie häufig eine Beteiligung an einer Personengesellschaft und gewerbliche Einkünfte von 45.000 € im selben Modellfall zusammentreffen.

| Zuordnung | Verbleibende Entlastung | Rückgang | Anteil der Tarifentlastung, der entfällt |
|---|---:|---:|---:|
| Geringste Überschneidung | 48,73 Mio. € | 0,79 Mio. € | 1,59 % |
| Unabhängige Zuordnung | 43,40 Mio. € | 6,11 Mio. € | 12,35 % |
| Größte Überschneidung | 38,08 Mio. € | 11,44 Mio. € | 23,10 % |

Die App berechnet die Differenzen und Anteile vor dem Runden. Im mittleren Szenario ergibt sich der Rückgang beispielsweise aus 49.517.263,00 € − 43.402.989,19 € = 6.114.273,81 €.

## Aussagekraft

Alle drei Szenarien verwenden dieselben Fallzahlen und Einkommenssummen. Der Beteiligungsanteil von 50 % je Tarifklasse ist eine Modellannahme. Die verwendete amtliche Tabelle zeigt die tatsächliche Zuordnung der Beteiligungen zu den gewerblichen Einkünften nicht.

Die Spannweite von **10,65 Mio. €** beschreibt, wie stark die verbleibende Entlastung im Ausgangsmodell allein von dieser Zuordnung abhängt. Sie ist kein Konfidenzintervall. Die Ergebnisse beziehen sich auf die ausgewählten Tarifklassen und erlauben keine Hochrechnung auf Deutschland.

## Lokal starten

Den vollständigen Ordner `shiny` mit seinen Unterordnern herunterladen. In RStudio [app.R](app.R) öffnen und **Run App** wählen. Benötigt werden R und das Paket `shiny`. Bei Bedarf lässt sich das Paket einmalig in der R-Konsole installieren.

```r
install.packages("shiny")
```

Alternativ im Hauptordner des GitHub-Projekts ausführen.

```r
shiny::runApp("shiny", launch.browser = TRUE)
```

## Daten und Reproduzierbarkeit

Die App liest zwei vorab in Python erzeugte Ergebnistabellen. Für die Anzeige genügt R.

| Datei | Verwendung |
|---|---|
| [szenarien_powerbi.csv](results/tables/szenarien_powerbi.csv) | Referenzwerte der Entlastung mit und ohne Anrechnung |
| [zuordnungsgrenzen_500.csv](results/tables/zuordnungsgrenzen_500.csv) | Drei Zuordnungen für die Erhöhung um 500 € |

Die mitgelieferten CSV-Dateien bilden einen festen Stand der Berechnung ab. Bei einer neuen Simulation müssen beide Dateien im Unterordner `shiny/results/tables/` gemeinsam aktualisiert werden. Die App prüft beim Start unter anderem die Anzahl der Szenarien, die Differenzen und die Referenzwerte.

Die Fallzahlen und Einkommenssummen stammen aus der Lohn- und Einkommensteuerstatistik 2022 des Statistischen Bundesamts, Tabelle 73111-02. Die [Dokumentation der Vorstudie](../README.md) beschreibt die Modellannahmen und die Berechnung.
