#import "../template.typ": *

// Title page
#set align(horizon + center)

#title(
	text( size: 25pt, fill: black, weight: "bold" )[
		#underline[#smallcaps(doc_title)]
	]
	+ v(0.5cm, weak: true)
  + align(horizon + right)[
	    #text(size: 20pt, fill: black, weight: "regular")[
        #smallcaps(organisation) \
    ]
  ]
)

#align(left + bottom)[
  Author(s): #authors \
  Date: #datetime.today().display("[day]-[month repr:short]-[year]") \
  Version: #text(fill: red, weight: "bold")[#version]
]

#pagebreak()