# ============================================================
# Höherer Grundfreibetrag und Gewerbesteueranrechnung
# Interaktiver Vergleich der vorab berechneten Szenarien
#
# Autorin: Aya Elsayed
# Projektstatus: Eigenständige wissenschaftliche Vorstudie
# Datenjahr: 2022
# Tarifjahr: 2025
# ============================================================

# Die Datei liegt neben README.md und run_analysis.py im Projektordner.
# In der R-Konsole aus dem Projektordner starten, z. B. mit
# shiny::runApp("app_vergleich.R", launch.browser = TRUE)

# 1. Für den Vergleich reichen Shiny und die R-Standardfunktionen.
library(shiny)

# ============================================================
# 2. Datenimport
# ============================================================

# Simulationsergebnisse aus Python

szenarien <- read.csv2(
  "results/tables/szenarien_powerbi.csv",
  fileEncoding = "UTF-8-BOM",
  stringsAsFactors = FALSE
)


# Zuordnungsgrenzen für die Erhöhung des
# Grundfreibetrags um 500 Euro

grenzen <- read.csv2(
  "results/tables/zuordnungsgrenzen_500.csv",
  fileEncoding = "UTF-8-BOM",
  stringsAsFactors = FALSE
)


# ============================================================
# 3. Datenvalidierung
# ============================================================

# 3.1 Dimensionen überprüfen

stopifnot(nrow(szenarien) == 3888)
stopifnot(nrow(grenzen) == 324)


stopifnot(length(unique(szenarien$Szenario)) == 972)


# 3.3 Fehlende Werte überprüfen

stopifnot(!anyNA(szenarien))
stopifnot(!anyNA(grenzen))


# 3.4 Datentypen der finanziellen Größen überprüfen

stopifnot(is.numeric(szenarien$Ohne_EUR))
stopifnot(is.numeric(szenarien$Mit_EUR))
stopifnot(is.numeric(szenarien$Differenz_EUR))

stopifnot(is.numeric(grenzen$Minimum_EUR))
stopifnot(is.numeric(grenzen$Unabhaengig_EUR))
stopifnot(is.numeric(grenzen$Maximum_EUR))


# 3.5 Rechnerische Konsistenz überprüfen

stopifnot(
  all(
    abs(
      szenarien$Ohne_EUR -
        szenarien$Mit_EUR -
        szenarien$Differenz_EUR
    ) < 0.01
  )
)


# 3.6 Konsistenz der Zuordnungsgrenzen überprüfen

stopifnot(
  all(
    grenzen$Minimum_EUR <=
      grenzen$Unabhaengig_EUR + 0.01
  )
)

stopifnot(
  all(
    grenzen$Unabhaengig_EUR <=
      grenzen$Maximum_EUR + 0.01
  )
)


message("Datenvalidierung erfolgreich abgeschlossen.")


# ============================================================
# 4. Vorbereitung des Ausgangsszenarios
# ============================================================

# Referenzszenario aus der Mikrosimulation

referenz <- subset(szenarien, Ausgangsszenario == "Ja")
referenz_grenzen <- subset(
  grenzen,
  Plus == 500 & Hebesatz == 400 & G_hoch == 45000 &
    Lage == "Mittel" & PG_Prozent == 50 & Beteiligte_PG == 4
)

# Anzahl der ausgewählten Beobachtungen überprüfen

stopifnot(nrow(referenz) == 4)
stopifnot(nrow(referenz_grenzen) == 1)


# Gesamte tarifliche Entlastung ohne Berücksichtigung
# der Veränderung der Gewerbesteueranrechnung

entlastung_ohne <- sum(referenz$Ohne_EUR)


# Gesamte Entlastung mit Gewerbesteueranrechnung

entlastung_mit <- sum(referenz$Mit_EUR)


# Differenz zwischen beiden Berechnungen

referenz_differenz <- sum(referenz$Differenz_EUR)


# ============================================================
# 5. Abgleich mit den Python-Ergebnissen
# ============================================================

stopifnot(
  abs(entlastung_ohne - 49517263.00) < 0.01
)

stopifnot(
  abs(entlastung_mit - 43402989.19) < 0.01
)

stopifnot(
  abs(referenz_differenz - 6114273.81) < 0.01
)

stopifnot(
  abs(
    referenz_differenz -
      referenz_grenzen$Unabhaengig_EUR
  ) < 0.01
)


message("Abgleich mit den Python-Ergebnissen erfolgreich.")


# ============================================================
# 6. Hilfsfunktionen zur Zahlenformatierung
# ============================================================

# Darstellung in Millionen Euro

mio <- function(x) {
  
  paste0(
    formatC(
      x / 1000000,
      format = "f",
      digits = 2,
      decimal.mark = ",",
      big.mark = "."
    ),
    " Mio. €"
  )
  
}


# Darstellung in Prozent

prozent <- function(x) {
  
  paste0(
    formatC(
      x * 100,
      format = "f",
      digits = 2,
      decimal.mark = ","
    ),
    " %"
  )
  
}

euro <- function(x) {
  paste0(formatC(x, format = "f", digits = 2,
                 big.mark = ".", decimal.mark = ","), " €")
}

# 7. Drei Zuordnungen für dieselben Steuerfälle
# Minimum und Maximum beziehen sich auf den Rückgang der Entlastung.
# Die Zuordnung zu den Überschneidungen gilt für dieses Ausgangsmodell.
vergleich <- data.frame(
  id = c("Minimum_EUR", "Unabhaengig_EUR", "Maximum_EUR"),
  titel = c("Geringste Überschneidung", "Unabhängige Zuordnung",
            "Größte Überschneidung"),
  rueckgang = c(referenz_grenzen$Minimum_EUR,
                referenz_grenzen$Unabhaengig_EUR,
                referenz_grenzen$Maximum_EUR),
  erklaerung = c(
    "So wenige Fälle mit 45.000 € gewerblichen Einkünften wie möglich werden einer Personengesellschaft zugeordnet.",
    "In beiden Einkommensgruppen jeder Tarifklasse wird für jeweils die Hälfte der Fälle eine Beteiligung angenommen.",
    "So viele Fälle mit 45.000 € gewerblichen Einkünften wie möglich werden einer Personengesellschaft zugeordnet."
  ),
  stringsAsFactors = FALSE
)
vergleich$mit <- entlastung_ohne - vergleich$rueckgang
vergleich$anteil <- vergleich$rueckgang / entlastung_ohne
spannweite <- diff(range(vergleich$mit))

stopifnot(
  all(vergleich$anteil >= 0 & vergleich$anteil <= 1),
  abs(vergleich$mit[2] - entlastung_mit) < 0.01,
  abs(sum(referenz$Gewicht) - 420222) < 0.01
)

# Eine Karte ist zugleich die Beschriftung der zugehörigen Auswahltaste.
# Die Balken haben alle denselben Nenner (Entlastung ohne Anrechnung).
karte <- function(i) {
  zeile <- vergleich[i, ]
  breite <- formatC(100 * (1 - zeile$anteil), format = "f",
                    digits = 5, decimal.mark = ".")
  tags$span(class = "karte",
            tags$span(class = "kartentitel", zeile$titel),
            tags$span(class = "klein", "Mit Anrechnung verbleiben"),
            tags$strong(class = "betrag", mio(zeile$mit)),
            tags$span(class = "balken", `aria-hidden` = "true",
                      tags$span(style = paste0("width:", breite, "%"))
            ),
            tags$span(class = "verlust",
                      tags$span("Rückgang"), tags$strong(mio(zeile$rueckgang))
            ),
            tags$span(class = "anteil", prozent(zeile$anteil), " der Tarifentlastung")
  )
}

# 8. Gestaltung und Benutzeroberfläche
stil <- "
  body { margin:0; color:#152e43; background:#f4f7f8;
    font:16px/1.5 'Segoe UI', Arial, sans-serif; font-variant-numeric:tabular-nums; }
  .studie { max-width:1100px; margin:0 auto; padding:24px 12px; }
  .studie p { margin:0; }
  .studie h1, .studie h2 { margin:0; font-weight:650; letter-spacing:-.025em; }
  .studie h1 { font-size:clamp(28px,3.8vw,42px); line-height:1.16; margin:6px 0 10px; }
  .studie h2 { font-size:21px; line-height:1.3; margin-bottom:5px; }
  .studie .kopf { display:flex; justify-content:space-between; flex-wrap:wrap;
    gap:4px 20px; font-size:14px; color:#476073; }
  .studie .thema { font-weight:650; color:#00695e; }
  .basis { padding:15px 20px; border-radius:12px; color:white; background:#15364c;
    display:flex; flex-wrap:wrap; align-items:center; gap:5px 28px; margin:18px 0 22px; }
  .basis strong { display:block; font-size:27px; white-space:nowrap; }
  .basis .hinweis { color:#d5e8f1; font-size:14px; }
  .studie .frage { max-width:880px; color:#324e60; }
  #zuordnung { width:100%; margin:0; }
  #zuordnung .shiny-options-group { display:grid;
    grid-template-columns:repeat(3,minmax(0,1fr)); gap:14px; margin:14px 0; }
  #zuordnung .radio, #zuordnung .form-check { padding:0; margin:0; position:relative; }
  #zuordnung label { display:block; margin:0; padding:0; cursor:pointer;
    width:100%; height:100%; font-weight:400; }
  #zuordnung input[type=radio] { position:absolute; margin:0; left:17px; top:20px;
    height:17px; width:17px; accent-color:#007668; z-index:1; cursor:pointer; }
  #zuordnung label > span:not(.karte) { display:block; height:100%; }
  .karte { display:flex; height:100%; flex-direction:column; padding:16px;
    border-radius:12px; border:1px solid #cbd9df; background:white;
    box-sizing:border-box; }
  #zuordnung label:hover .karte { border-color:#007668; }
  #zuordnung input:checked + .karte, #zuordnung input:checked + span .karte, #zuordnung label:has(input:checked) .karte {
    border-color:#007668; box-shadow:inset 0 0 0 1px #007668; background:#effaf7; }
  #zuordnung input:focus-visible + .karte, #zuordnung input:focus-visible + span .karte { outline:3px solid #2d6cbb; outline-offset:3px; }
  .kartentitel { padding-left:26px; font-size:16px; line-height:1.38;
    font-weight:650; margin-bottom:18px; flex-grow:1; }
  .klein, .anteil { font-size:14px; color:#486171; }
  .betrag { font-size:clamp(23px,2.4vw,31px); color:#006b5d; line-height:1.3; }
  .balken { display:block; height:10px; margin:14px 0; border-radius:8px;
    background:#d87922; overflow:hidden; }
  .balken > span { display:block; height:100%; background:#098675; }
  .verlust { display:flex; justify-content:space-between; flex-wrap:wrap;
    gap:2px 6px; font-size:15px; }
  .verlust strong { color:#9a4806; }
  .anteil { display:block; margin-top:3px; }
  .deutung { border-left:4px solid #007668; padding:12px 17px; margin:16px 0;
    background:#e4f1ef; border-radius:0 10px 10px 0; }
  .studie .rechnung { font-size:14px; margin-top:5px; color:#344f60; }
  .studie details { padding:11px 0; border-top:1px solid #cbd9df; font-size:15px; }
  .studie summary { font-weight:600; cursor:pointer; display:list-item; color:#214659; }
  .studie details p, .studie details ul { margin:8px 0; }
  .studie ul { padding-left:22px; }
  .studie footer { display:flex; flex-wrap:wrap; justify-content:space-between;
    gap:5px 16px; border-top:1px solid #cbd9df; padding-top:14px; color:#496172; font-size:14px; }
  .studie a { color:#00675e; text-decoration:underline; }
  @media(max-width:850px) {
    #zuordnung .shiny-options-group { grid-template-columns:1fr; gap:9px; }
    .studie { padding:15px 0; }
    .karte { display:grid; grid-template-columns:1fr auto; gap:3px 6px; padding:13px; }
    .kartentitel { grid-column:1/-1; margin:0 0 4px; padding-left:24px; }
    #zuordnung input[type=radio] { left:14px; top:16px; }
    .klein { align-self:center; }
    .betrag { align-self:center; font-size:21px; }
    .balken { grid-column:1/-1; margin:4px 0; height:7px; }
    .verlust { grid-column:1/-1; }
    .anteil { grid-column:1/-1; margin:0; }
    .basis { display:block; padding:12px 15px; }
    .basis strong { display:block; }
  }
  @media(max-width:400px) {
    .klein, .betrag { grid-column:1/-1; }
  }
"
ui <- fluidPage(
  lang = "de",
  title = "Wie viel Entlastung bleibt?",
  tags$head(tags$style(HTML(stil))),
  tags$main(class = "studie",
            tags$header(
              div(class = "kopf",
                  tags$span(class = "thema", "Einkommensteuer · Mikrosimulation"),
                  tags$span("Deutschland · Datenjahr 2022 · Tarifjahr 2025")
              ),
              h1("Wie viel Entlastung bleibt?"),
              p("Der Grundfreibetrag steigt im Modell um 500 €. Wie verändert die Gewerbesteueranrechnung die Entlastung in zwei ausgewählten Tarifklassen?")
            ),
            div(class = "basis",
                div("Entlastung ohne Anrechnung", tags$strong(mio(entlastung_ohne))),
                div(class = "hinweis", "Gleiche Ausgangslage für alle drei Szenarien",
                    tags$br(), "420.222 Steuerfälle · Je Tarifklasse wird für 50 % der Fälle eine Beteiligung angenommen.")
            ),
            h2(id = "szenarien", "Drei Annahmen im Vergleich"),
            p(class = "frage",
              "Wie oft fallen 45.000 € gewerbliche Einkünfte und eine Beteiligung an einer Personengesellschaft im selben Steuerfall zusammen? Wähle eine Karte für den Rechenweg."
            ),
            radioButtons(
              inputId = "zuordnung",
              label = tags$span(style = "position:absolute;clip-path:inset(50%);width:1px;height:1px;overflow:hidden",
                                "Zuordnung der Steuerfälle auswählen"),
              choiceNames = lapply(seq_len(nrow(vergleich)), karte),
              choiceValues = as.list(vergleich$id),
              selected = "Unabhaengig_EUR", width = "100%"
            ),
            div(class = "deutung", `aria-live` = "polite",
                textOutput("einordnung"),
                div(class = "rechnung", textOutput("rechnung"))
            ),
            p(tags$strong(paste0("Die Spannweite beträgt ", mio(spannweite), ".")),
              
              " Die Fallzahlen und Einkommenssummen sind in allen drei Szenarien gleich. Nur die Zuordnung der Beteiligungen ändert sich."
            ),
            p(class = "klein", style = "margin:6px 0 17px",
              "Die drei Szenarien gelten für die ausgewählten Tarifklassen. Die Spannweite ist modellabhängig und kein Konfidenzintervall."
            ),
            tags$details(
              tags$summary("Warum kann die Entlastung kleiner ausfallen?"),
              p("Sinkt die tarifliche Einkommensteuer, kann im Modell auch der Höchstbetrag der nutzbaren Gewerbesteueranrechnung sinken. Wo diese Grenze greift, geht ein Teil der Tarifentlastung verloren. Die Gewerbesteuer selbst bleibt unverändert."),
              p("Die amtliche Tabelle zeigt nicht, wie häufig höhere gewerbliche Einkünfte und Beteiligungen zusammenfallen. Die unabhängige Zuordnung ist eine Vergleichsannahme. Aus den Daten lässt sich kein wahrscheinlichstes Szenario ableiten.")
            ),
            tags$details(
              tags$summary("Daten, feste Annahmen und Rundung"),
              tags$ul(
                tags$li("Grundtarif von 30.000 bis unter 37.500 € zu versteuerndem Einkommen (154.855 Fälle)."),
                tags$li("Splittingtarif von 60.000 bis unter 75.000 € zu versteuerndem Einkommen (265.367 Fälle)."),
                tags$li("Je Tarifklasse gilt das mittlere zu versteuernde Einkommen. Die gewerblichen Einkünfte betragen 10.000 oder 45.000 € je Fall."),
                tags$li("Gewerbesteuerhebesatz 400 %. Die Hälfte der Fälle je Tarifklasse entfällt auf Einzelunternehmen, die andere Hälfte auf Beteiligungen mit vier gleich großen Gewinnanteilen je Gesellschaft.")
              ),
              p("Die App zeigt vorab in Python berechnete Modellergebnisse. Der relative Rückgang bezieht sich auf die Entlastung ohne Anrechnung. Gerechnet wird mit ungerundeten Beträgen. Erst die Anzeige rundet auf Cent bzw. auf zwei Nachkommastellen in Millionen Euro."),
              p("Quelle der Fallzahlen und Einkommenssummen ist die Lohn- und Einkommensteuerstatistik 2022 des Statistischen Bundesamts, Tabelle 73111-02. Die Ergebnisse lassen sich nicht auf ganz Deutschland hochrechnen.")
            ),
            tags$footer(
              tags$span("Aya Elsayed · Eigenständige wissenschaftliche Vorstudie"),
              tags$a("Forschungsprojekt auf GitHub",
                     href = "https://github.com/ModelLearnRepeat/income-tax-reform-simulation",
                     target = "_blank", rel = "noopener noreferrer")
            )
  )
)

# 9. Die Auswahl ändert den Rechenweg unter den drei Karten.
rechenweg <- function(zeile) {
  paste0("Ohne Anrechnung − mit Anrechnung = Rückgang", "  ·  ",
         euro(entlastung_ohne), " − ", euro(zeile$mit), " = ",
         euro(zeile$rueckgang))
}

server <- function(input, output, session) {
  auswahl <- reactive({
    req(input$zuordnung %in% vergleich$id)
    vergleich[vergleich$id == input$zuordnung, , drop = FALSE]
  })
  output$einordnung <- renderText({
    auswahl()$erklaerung
  })
  output$rechnung <- renderText({
    rechenweg(auswahl())
  })
}

shinyApp(ui = ui, server = server)

