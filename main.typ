#import "@preview/abbr:0.3.0"
#import "template.typ": *


#set text(font: "Roboto")

#include("chapters/title.typ")

#set text(size: 10pt, hyphenate: true)

#set page(footer: context {
  if counter(page).get().first() > 1 [
    #doc_title : #text(fill: red, weight: "bold")[#version]
    #h(1fr)
    #organisation
  ]
}
)

// page numbering
#counter(page).update(1)
#set page(header: context [
  #h(1fr)
  #counter(page).display("1 of 1", both: true)
])

#include("chapters/contents.typ")

// Todo: Find out how to move abbreviations into own file
// Abbreviations 

#show: abbr.show-rule

#abbr.list()
#abbr.make(
  ("FIB", "Focused Ion Beam"),
  ("JTAG", "Joint Test Action Group"),
  ("DFT", "Design-For-Testability"),
  ("OTP", "One-Time Programmable"),
  ("SoC", "System-on-Chip"),
  ("RMA", "Return Material Authorization"),
)

#pagebreak()

// Document Starts Here
#set heading(numbering: "1.")

#include("chapters/intro.typ")
#include("chapters/security_goals.typ")
#include("chapters/threat_model.typ")

#pagebreak()
#bibliography("references.bib")
