# Höherer Grundfreibetrag und Gewerbesteueranrechnung

**Autorin:** Aya Elsayed  
**Akademischer Hintergrund:** Masterstudentin der Statistik
an der Otto-von-Guericke-Universität Magdeburg

**Projektstatus:** Eigenständige wissenschaftliche Vorstudie

Deutschland · Datenjahr 2022 · Tarifjahr 2025

Dieses Forschungsprojekt wurde aus eigener Initiative
und unabhängig von einer institutionellen Beauftragung
oder universitären Betreuung entwickelt.

[Untersuchungsdesign](#untersuchungsdesign) · [Ergebnisse](#ergebnisse) · [Forschungsbedarf](#forschungsbedarf) · [Reproduktion](#reproduktion)

## Forschungsfrage

**Wie verändert sich die geschätzte Entlastung durch einen um 500 € höheren Grundfreibetrag, wenn die Gewerbesteueranrechnung mitberechnet wird?**

Sinkt die tarifliche Einkommensteuer, kann ein Steuerfall unter Umständen weniger Gewerbesteuer anrechnen. Wie stark das die Entlastung mindert, hängt auch davon ab, welche gewerblichen Einkünfte aus Beteiligungen an Personengesellschaften stammen. Diese Zuordnung fehlt in der verwendeten Tabelle.

Die Vorstudie untersucht, welche Ergebnisse mit denselben Fallzahlen und Einkommenssummen vereinbar sind. Für zwei ausgewählte Tarifklassen reicht die Differenz zwischen beiden Rechnungen im Ausgangsmodell von **0,79 bis 11,44 Mio. €**.

## Untersuchungsdesign

Die deterministische Mikrosimulation gewichtet Modellfälle anhand der [Lohn- und Einkommensteuerstatistik 2022](https://www.destatis.de/DE/Themen/Staat/Steuern/Lohnsteuer-Einkommensteuer/Publikationen/Downloads-Lohn-und-Einkommenssteuern/statistischer-bericht-lohn-einkommensteuer-2140710227005.html). Die Klassengrenzen sind beim Splitting doppelt so hoch, damit die Einkommen je Tarifhälfte vergleichbar sind.

| Tarif | Zu versteuerndes Einkommen | Fälle mit positiven gewerblichen Einkünften |
|---|---|---:|
| Grundtarif | 30.000 bis unter 37.500 € | 154.855 |
| Splittingtarif | 60.000 bis unter 75.000 € | 265.367 |
| **Auswahl** | | **420.222** |

Die Auswahl entspricht 12,81 % aller Fälle mit positiven gewerblichen Einkünften in Tabelle 73111-02. Zusammen veranlagte Paare zählen jeweils als ein Fall. Fälle mit einem zu versteuernden Einkommen von null sind laut Tabellenfußnote ausgeschlossen.

Die Rechnung wendet den Tarif von 2025 auf nominal unveränderte Einkommen aus 2022 an. Im Reformszenario steigt die steuerfreie Grenze von 12.096 auf 12.596 €. Die Entlastung wird für dieselben Fälle einmal ohne und einmal mit neu berechneter Ermäßigung nach [§ 35 EStG](https://www.gesetze-im-internet.de/estg/__35.html) ermittelt. **Die Differenz entspricht dem Rückgang der nutzbaren Anrechnung.** Die Gewerbesteuer selbst bleibt konstant.

<details>
<summary>Modellannahmen und Berechnung</summary>

Die Reform senkt die ungerundete Steuer des [Grundtarifs 2025](https://rvrecht.deutsche-rentenversicherung.de/SharedDocs/rvRecht/05_Normen_und_Vertraege/02_C-K/EStG/0032a/0032a_2025_01_01.html) um den bisherigen Steuerbetrag an der neuen Grenze, höchstens bis auf null. Das sind 72,33075 € vor Abrundung je Tarifhälfte. Die übrigen Tarifgrenzen bleiben unverändert.

| Merkmal | Annahme im Ausgangsszenario |
|---|---|
| Gewerbliche Einkünfte | 10.000 oder 45.000 € je Fall, gewichtet nach amtlicher Fallzahl und Einkommenssumme |
| Zu versteuerndes Einkommen der ausgewählten Fälle | Mittel aller Fälle der jeweiligen Tarifklasse |
| Summe der positiven Einkünfte | 50.000 € im Grundtarif und 100.000 € im Splittingtarif |
| Unternehmensstruktur | Ein Einzelunternehmen oder eine Beteiligung je Fall. Vier gleich hohe Gewinnanteile je Personengesellschaft |
| Gewerbesteuer | Hebesatz 400 %. Vereinfachte Ermittlung des Gewerbeertrags aus den Gewinnanteilen |

Im Modell gelten die positiven gewerblichen Einkünfte als grundsätzlich begünstigt. Dabei bezeichnen $M$ den anteiligen Messbetrag, $W$ die anteilige Gewerbesteuer, $q$ den gewerblichen Anteil an den positiven Einkünften und $T_t$ die tarifliche Steuer. Für die Anrechnung $A_t$ und die Differenz der Entlastungen gilt im vereinfachten Einbetriebsfall

$$
A_t = \min(4M,W,qT_t), \qquad
D_{\mathrm{ohne}}-D_{\mathrm{mit}} = A_{\mathrm{vor}}-A_{\mathrm{nach}}.
$$

Die betriebliche Berechnung orientiert sich an [§ 11 GewStG](https://www.gesetze-im-internet.de/gewstg/__11.html) und [§ 16 GewStG](https://www.gesetze-im-internet.de/gewstg/__16.html). Das Modell vernachlässigt unter anderem Hinzurechnungen, Kürzungen und Verlustvorträge.

</details>

## Ergebnisse

Ohne Anrechnung beträgt die Entlastung **49,52 Mio. €**. In jeder Tarifklasse bleibt der angenommene Anteil der Beteiligungsfälle bei 50 %. Nur die Überschneidung zwischen einer Beteiligung und dem höheren der beiden gewerblichen Modellbeträge (45.000 statt 10.000 €) variiert.

| Zuordnung innerhalb jeder Tarifklasse | Entlastung mit Anrechnung | Differenz |
|---|---:|---:|
| Geringstmögliche Überschneidung | 48,73 Mio. € | 0,79 Mio. € |
| Unabhängige Zuordnung | 43,40 Mio. € | 6,11 Mio. € |
| Größtmögliche Überschneidung | 38,08 Mio. € | 11,44 Mio. € |

Die Differenzen wurden vor dem Runden berechnet. Die Fréchet-Grenzen geben an, wie klein oder groß die Überschneidung bei festen Randverteilungen sein kann. Die Spannweite gilt für die gewählten Modellfälle. Sie ist kein Konfidenzintervall und erlaubt keine Hochrechnung auf Deutschland.

### In welcher Tarifklasse fehlen die entscheidenden Angaben?

Von der Spannweite von 10,65 Mio. € entfallen **7,81 Mio. € (73,3 %) auf die Splittingklasse**. Wäre die Zuordnung dort vollständig bekannt, blieben im Ausgangsmodell 2,84 Mio. € Spannweite aus der Grundtarifklasse.

Bei unveränderter Reformhöhe trägt die Splittingklasse in 180 von 324 Parameterkombinationen mehr zur Spannweite bei, die Grundtarifklasse in 9. In 135 Kombinationen spielt die Zuordnung in beiden Klassen keine Rolle. Diese Häufigkeiten beschreiben das untersuchte Raster. Sie sind keine Eintrittswahrscheinlichkeiten.

<details>
<summary>Zusatzrechnung nach der letzten Zelle von Notebook 03 reproduzieren</summary>

Die Breite je Tarif ist die Differenz zwischen größtem und kleinstem Modellwert bei festgehaltenen übrigen Parametern. Da die Zuordnung für jede Tarifklasse separat variieren darf, addieren sich die beiden Breiten.

```python
breiten = (
    je_tarif.assign(Breite_EUR=je_tarif["Maximum_EUR"] - je_tarif["Minimum_EUR"])
    .pivot(index=parameter, columns="Tarif", values="Breite_EUR")
    .round(2)
)
assert len(breiten) == 324 and not breiten.isna().any().any()
referenz_breite = ausgang(breiten.reset_index())[["Grund", "Splitting"]].iloc[0]
print(referenz_breite, referenz_breite.sum())
print(referenz_breite["Splitting"] / referenz_breite.sum())
print((breiten["Splitting"] > breiten["Grund"]).sum())
print((breiten["Grund"] > breiten["Splitting"]).sum())
print((breiten.sum(axis=1) == 0).sum())
```

</details>

## Forschungsbedarf

**Priorität hat die Splittingklasse von 60.000 bis unter 75.000 €.** Eine zusätzliche Kreuztabelle sollte gewerbliche Einkünfte nach Einzelunternehmen, Beteiligungen und Mischfällen auf Ebene des Steuerfalls ausweisen. Der Vergleich der Spannweiten mit und ohne diese Angaben zeigt, wie viel Unsicherheit über die Zuordnung verbleibt.

| Erweiterung | Erforderliche Untersuchung |
|---|---|
| Externe Validierung | Daten- und Tarifjahr angleichen. Fallzahl und Gesamtbetrag der tatsächlich genutzten Ermäßigungen nach § 35 mit den Modellwerten vergleichen. Diese Kennzahlen bei der Kalibrierung zurückhalten. |
| Partielle Identifikation | Die zwei Einkommenswerte durch feinere Klassen ersetzen. Prüfen, welche Unter- und Obergrenzen allein aus den amtlichen Summen und welche erst aus zusätzlichen Verteilungsannahmen folgen. |
| Multivariate Statistik | Mit gemeinsam beobachteten Merkmalen den Zusammenhang zwischen Gewerbeeinkünften, Beteiligung und übrigen Einkünften schätzen. An separaten Daten prüfen, wie gut sich die Anrechnung gegenüber der bisherigen Unabhängigkeitsannahme vorhersagen lässt. |
| Zeitreihenanalyse | Einkommensbegriffe und Klassen über mehrere Jahre harmonisieren. Dieselbe Reform bei konstantem und bei jahresspezifischem Tarif simulieren, um Tarif- und Strukturänderungen zu unterscheiden. |
| Regionale Analyse | Betriebsort und Wohnort unterscheiden. Die Ergebnisse mit kommunalen Hebesätzen und mit einem einheitlichen Hebesatz vergleichen. |

Mögliche Datenquellen sind die [Lohn- und Einkommensteuerstatistik der Forschungsdatenzentren](https://www.forschungsdatenzentrum.de/de/steuern/lest) und das [Business-Tax-Panel](https://www.forschungsdatenzentrum.de/de/steuern/btp). Zugang, Merkmalsumfang und Verknüpfbarkeit sind offen. Unternehmenszahlen lassen sich nicht direkt in Anteile von Steuerfällen umrechnen.

Die statische Simulation liefert keine Aussagen über Beschäftigung, Produktion oder Inflation. Dafür wäre eine eigene Wirkungsanalyse mit beobachteten Reformen und einer Strategie zur kausalen Identifikation erforderlich.

## Reproduktion

Die [aufbereitete Modellbasis](data/processed/modellbasis_2022.csv) mit 44 Tabellenzeilen ist enthalten. Für die Simulation genügt Python 3.12 mit den [angegebenen Paketversionen](requirements.txt). Die Berechnung verwendet keine Zufallsziehungen.

Unter Windows im Projektordner in PowerShell ausführen.

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe run_analysis.py
```

Das [Startskript](run_analysis.py) führt die Notebooks 02 und 03 aus und prüft unter anderem die Referenzdifferenz von **6.114.273,81 €**. Der aufklappbare Abschnitt unter den Ergebnissen enthält die Zusatzrechnung für Notebook 03. Die Rechenprüfungen bestätigen die interne Konsistenz. Eine externe Validierung der Steuerbeträge steht aus.

| Analyseschritt | Datengrundlage und Ergebnisse |
|---|---|
| [01 · Datenaufbereitung](notebooks/01_Datenbasis_und_EDA.ipynb) | Destatis-Tabelle 73111-02, bedingte Häufigkeiten, Abgleich der Fallzahlen und Summen |
| [02 · Mikrosimulation](notebooks/02_Deterministische_Mikrosimulation.ipynb) | Modellfälle, Tarifvergleich und drei Zuordnungen der Rechtsformen |
| [03 · Sensitivitätsanalyse](notebooks/03_Sensitivitaetsanalyse.ipynb) | [972 Szenarien](results/tables/szenarien_powerbi.csv), [Zuordnungsgrenzen für 324 Varianten](results/tables/zuordnungsgrenzen_500.csv) und [Abbildung zum Beteiligungsanteil](results/figures/03_sensitivitaet.png) |


[**→ Interaktive Shiny-App öffnen**](https://01a2c346-26da-a484-5df6-7a96f52ffbd1.share.connect.posit.cloud/)


<details>
<summary>Vollständiger Lauf ab dem amtlichen Originalbericht und Hinweise zum Datenexport</summary>

Den [Excel-Bericht von Destatis](https://www.destatis.de/DE/Themen/Staat/Steuern/Lohnsteuer-Einkommensteuer/Publikationen/Downloads-Lohn-und-Einkommenssteuern/statistischer-bericht-lohn-einkommensteuer-2140710227005.html) herunterladen und als `data/raw/statistischer-bericht-lohn-einkommensteuer-2140710227005.xlsx` ablegen. Das erste Notebook verwendet das Blatt `csv-73111-02`.

```powershell
.\.venv\Scripts\python.exe run_analysis.py --eda
```

Die beiden Ergebnisdateien verwenden UTF-8, Semikolon und Dezimalkomma. Im Power-BI-Export gehören vier Zeilen zu jedem Szenario. Für die Referenzrechnung auf `Ausgangsszenario = Ja` filtern und `Differenz_EUR` summieren. Bei Vergleichen nach `Szenario` gruppieren. Verschiedene Szenarien bilden dieselben Steuerfälle unter alternativen Annahmen ab.

</details>

**Datenquelle**

© Statistisches Bundesamt (Destatis), 2026. *Statistischer Bericht zur Lohn- und Einkommensteuer 2022*, Tabelle 73111-02. Die Modellbasis ist ein bearbeiteter Auszug. Alle Simulationsergebnisse beruhen auf eigenen Berechnungen.
