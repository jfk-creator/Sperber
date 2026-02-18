//DATA
//
#let businessName    = [*JFK Creator*]
#let businessTelefon = [+49 157 989 7865]
#let businessMail    = [hallo\@jkliebhan.de]
#let businessWebsite = [jkliebhan.de]
#let businessAdress  = [Schlossallee 42#linebreak()88651 Monopoly]


#let clientBusinessName    = [*LadiesMan217*]
#let clientContactPerson = [Sam Witwicky] 
#let clientAdress  = [2187 West 24th Street,#linebreak() Los Angelos, CA 990018]

#let clientId  = [A000]
#let invoiceId = 1000
#let date = datetime.today().display("[day].[month].[year]")

#let invoiceTitle = [Produktbilder]
#let paymentTermInDays = 14


#set page(
  margin: (top: 1.5cm, bottom: 4cm),
  footer-descent: 0.0cm,
  footer: context [

    #grid( columns: (4fr , 1fr), align: horizon, row-gutter: 2.5em, 
    [ 
      #businessName #linebreak()
      #businessAdress #linebreak() 
      #businessTelefon #linebreak() 
      #businessMail #linebreak() 
      #businessWebsite #linebreak() 
    ],
    [
      Empfänger Name
      Bank Name
      IBAN: DE89 3704 0044 0532 0130 00
      BIC: BYLADEM1001
    ]
  )
  #align(center)[#context counter(page).display()]
]
)

//HEAD
//
#grid( columns: (4fr , 1fr), align: horizon, row-gutter: 2.5em, 
  [ #businessName ], 
  [
    = Rechnung 
    #date #linebreak()
    Kundennr: #clientId #linebreak()
    Rechnungsnr: #invoiceId #linebreak()
  ],
  [ 
    #clientBusinessName #linebreak()
    #clientContactPerson #linebreak() 
    #clientAdress #linebreak() 
  ], 
  [ 
    #businessName #linebreak()
    #businessAdress #linebreak() 
    #businessTelefon #linebreak() 
    #businessMail #linebreak() 
    #businessWebsite #linebreak() 
  ] 
) 

//WELCOME TEXT 
//

#v(3em)
= #invoiceTitle

#v(1.5em)
Vielen Dank für das Vertrauen und die tolle Zusammenarbeit bei diesem Projekt. Der Rechnungsbetrag ist innerhalb des vereinbarten Zahlungsziels von #paymentTermInDays Tagen zu begleichen.

#grid(
  columns: ( 1fr, 2fr, 1fr, 1fr, 1fr, 1fr), 
  inset: 1em,
  stroke: 0.5pt + black,
  grid.header(
    text(size: 9pt)[*Position*], 
    text(size: 9pt)[*Bezeichnung*], 
    text(size: 9pt)[*Menge*], 
    text(size: 9pt)[*Einheit*], 
    text(size: 9pt)[*Einzel €*], 
    text(size: 9pt)[*Gesamt €*],),
  //
  [1],
  [=== Vorproduktion ],
  [1],
  [Stück],
  [40],
  [40],
  //
  [2],
  [
    === Produktion
    12.02.26
  ],
  [2],
  [Stunden],
  [60],
  [120],
  //
  [3],
  [=== Bildbearbeitung],
  [4],
  [Stück],
  [40],
  [160],
  //
  [4],
  [=== Fahrtkosten],
  [34],
  [Kilometer],
  [0,30],
  [10,20],
)

